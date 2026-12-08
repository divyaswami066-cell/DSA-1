$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$outDir = Join-Path $projectRoot 'out'
$testDir = Join-Path $projectRoot 'tests'
$sources = @(Get-ChildItem -Path $projectRoot -Recurse -Filter '*.java' -File | Sort-Object FullName)
if ($sources.Count -ne 60) {
    throw "Expected exactly 60 Java sources under '$projectRoot'; found $($sources.Count)."
}
$javac = Get-Command javac -ErrorAction SilentlyContinue
$java = Get-Command java -ErrorAction SilentlyContinue
if ($null -eq $javac -or $null -eq $java) {
    throw 'Java JDK not found. Install a JDK (which provides both java and javac), add its bin folder to PATH, then reopen PowerShell.'
}
New-Item -ItemType Directory -Path $outDir -Force | Out-Null
$compileResults = @()
foreach ($source in $sources) {
    $className = [IO.Path]::GetFileNameWithoutExtension($source.Name)
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $messages = & $javac.Source -encoding UTF-8 -d $outDir $source.FullName 2>&1
    $exitCode = $LASTEXITCODE
    $ErrorActionPreference = $previousErrorActionPreference
    if ($exitCode -eq 0) {
        $compileResults += [pscustomobject]@{ Class = $className; Status = 'PASS'; Error = '' }
    } else {
        $compileResults += [pscustomobject]@{ Class = $className; Status = 'FAIL'; Error = ($messages -join [Environment]::NewLine) }
    }
}
Write-Output '=== Compilation results ==='
$compileResults | Format-Table Class, Status -AutoSize | Out-String | Write-Output
$compileFailures = @($compileResults | Where-Object Status -eq 'FAIL')
if ($compileFailures.Count -gt 0) {
    foreach ($failure in $compileFailures) {
        Write-Output "--- Compile error: $($failure.Class) ---"
        Write-Output $failure.Error
    }
    Write-Error "$($compileFailures.Count) program(s) failed compilation; demonstrations were not run."
    exit 1
}
Write-Output 'All 60 programs compiled successfully.'

$runResults = @()
foreach ($source in $sources) {
    $className = [IO.Path]::GetFileNameWithoutExtension($source.Name)
    $inputPath = Join-Path $testDir ($className + '.in')
    $expectedPath = Join-Path $testDir ($className + '.expected')
    if (-not (Test-Path -LiteralPath $inputPath) -or -not (Test-Path -LiteralPath $expectedPath)) {
        $runResults += [pscustomobject]@{ Class = $className; Status = 'FAIL'; Output = 'Missing input or expected-output fixture.' }
        continue
    }
    $startInfo = New-Object System.Diagnostics.ProcessStartInfo
    $startInfo.FileName = $java.Source
    $startInfo.Arguments = '-cp "' + $outDir + '" ' + $className
    $startInfo.WorkingDirectory = $projectRoot
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $startInfo.RedirectStandardInput = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $process = New-Object System.Diagnostics.Process
    $process.StartInfo = $startInfo
    [void]$process.Start()
    $inputText = [IO.File]::ReadAllText($inputPath)
    $process.StandardInput.Write($inputText)
    $process.StandardInput.Close()
    $stdout = $process.StandardOutput.ReadToEnd()
    $stderr = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    $actual = [regex]::Replace($stdout.Replace("`r`n", "`n"), '\s+$', '')
    $expectedText = [IO.File]::ReadAllText($expectedPath).Replace("`r`n", "`n")
    $expected = [regex]::Replace($expectedText, '\s+$', '')
    $status = if ($process.ExitCode -eq 0 -and $actual -ceq $expected) { 'PASS' } else { 'FAIL' }
    $shownOutput = $stdout.TrimEnd()
    if ($stderr) { $shownOutput += "`nSTDERR: " + $stderr.TrimEnd() }
    if ($process.ExitCode -ne 0) { $shownOutput += "`nExit code: " + $process.ExitCode }
    if ($actual -cne $expected) { $shownOutput += "`nExpected: " + $expected }
    $runResults += [pscustomobject]@{ Class = $className; Status = $status; Output = $shownOutput }
}
Write-Output '=== Sample runs ==='
foreach ($result in $runResults) {
    Write-Output ("[{0}] {1}" -f $result.Status, $result.Class)
    Write-Output $result.Output
}
$runResults | Group-Object Status | ForEach-Object { Write-Output ("{0}: {1}" -f $_.Name, $_.Count) }
$runFailures = @($runResults | Where-Object Status -eq 'FAIL')
if ($runFailures.Count -gt 0) { exit 1 }
Write-Output 'All 60 sample tests passed.'