# Running DSA30 in VS Code

## Open the project
1. In VS Code, choose **File > Open Folder...**.
2. Select the `DSA30` folder (the folder containing this guide).
3. If prompted, trust the folder only if you recognize its contents.

## Check Java and run every example
1. Open **Terminal > New Terminal**. Choose PowerShell as the terminal profile.
2. Check the JDK commands:

   ```powershell
   java -version
   javac -version
   ```

   Both must work. Install a Java Development Kit (JDK), not only a runtime, if `javac` is missing. Add the JDK `bin` folder to `PATH`, then restart VS Code.
3. Run all compilation and sample tests:

   ```powershell
   .\run_all.ps1
   ```

   The script compiles each source into `out`, feeds its individual input from `tests`, compares output against its `.expected` file, and reports compilation and run results. It stops before running programs if any source fails to compile.
4. If PowerShell blocks the script, allow it for this terminal process only:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\run_all.ps1
   ```

   This does not change the machine-wide or account-wide execution policy. If organizational policy prevents this, ask your administrator rather than changing a broader policy.

## Run one program
From the `DSA30` terminal, compile a source and run its class. For example:

```powershell
javac -d out .\Part1_BasicNumbers\PrimeOP.java
java -cp out PrimeOP
```

The program reads from the terminal. Type its input and press Enter; for arrays, enter the size followed by the values. Each program's example input is in `tests\<ClassName>.in`.

## Find compiled classes
`.\run_all.ps1` compiles classes into `out`. A full `javac` compile also places a `.class` file beside each `.java` file in its part folder. Since these examples use the default package, a class can be launched with either `java -cp out ClassName` or `java -cp .\Part1_BasicNumbers ClassName` for a class in that folder.

## Troubleshoot compilation
- Confirm `java -version` and `javac -version` both succeed in the VS Code terminal.
- Check that the public class name matches the `.java` filename exactly.
- Read the compiler's first reported file and line number; fix that source, then rerun `.\run_all.ps1`.
- Use `javac -encoding UTF-8 -d out .\PartX_Folder\ClassName.java` to compile one file.
- No Maven, Gradle, or external libraries are required.