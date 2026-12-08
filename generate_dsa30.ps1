$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location) 'DSA30'
$partNames = @(
    'Part1_BasicNumbers',
    'Part2_ArraySearching',
    'Part3_ArrayManipulation',
    'Part4_PairsSubarrays',
    'Part5_Strings',
    'Part6_Mathematics'
)
if (Test-Path -LiteralPath $root) {
    throw "Refusing to overwrite existing folder: $root"
}
New-Item -ItemType Directory -Path $root | Out-Null
foreach ($part in $partNames) { New-Item -ItemType Directory -Path (Join-Path $root $part) | Out-Null }
New-Item -ItemType Directory -Path (Join-Path $root 'tests') | Out-Null

$programs = @{}
function Add-Program([string]$part, [string]$name, [string]$code, [string]$input, [string]$expected) {
    $script:programs[$name] = [pscustomobject]@{ Part = $part; Name = $name; Code = $code.Trim() + "`r`n"; Input = $input; Expected = $expected.Trim() }
}

$p = 'Part1_BasicNumbers'
Add-Program $p PrimeBF @'
import java.util.Scanner;

public class PrimeBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean prime = n >= 2;
        // Brute force: try every possible divisor below n.
        // Time: O(n); auxiliary space: O(1).
        for (long i = 2; prime && i < n; i++) {
            if (n % i == 0) prime = false;
        }
        System.out.println("Prime: " + prime);
    }
}
'@ '1' 'Prime: false'
Add-Program $p PrimeOP @'
import java.util.Scanner;

public class PrimeOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean prime = n >= 2;
        // A composite number has a factor no larger than its square root.
        // Time: O(sqrt(n)); auxiliary space: O(1).
        for (long i = 2; prime && i <= n / i; i++) {
            if (n % i == 0) prime = false;
        }
        System.out.println("Prime: " + prime);
    }
}
'@ '1' 'Prime: false'
Add-Program $p NumPalBF @'
import java.util.Scanner;

public class NumPalBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean palindrome = n >= 0;
        // Reverse the decimal text so large reversed values cannot overflow.
        // Time: O(d); auxiliary space: O(d).
        String text = Long.toString(n);
        String reversed = new StringBuilder(text).reverse().toString();
        palindrome = palindrome && text.equals(reversed);
        System.out.println("Palindrome: " + palindrome);
    }
}
'@ '0' 'Palindrome: true'
Add-Program $p NumPalOP @'
import java.util.Scanner;

public class NumPalOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean palindrome = n >= 0;
        long remaining = n;
        long place = 1;
        // Compare outer digits, then remove them. Negative values are not palindromes.
        // Time: O(d); auxiliary space: O(1).
        while (palindrome && remaining >= 10) {
            while (remaining / place >= 10) place *= 10;
            long first = remaining / place;
            long last = remaining % 10;
            if (first != last) palindrome = false;
            remaining = (remaining % place) / 10;
            place /= 100;
        }
        System.out.println("Palindrome: " + palindrome);
    }
}
'@ '0' 'Palindrome: true'
Add-Program $p DigitSumBF @'
import java.util.Scanner;

public class DigitSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        String digits = Long.toString(n).replace("-", "");
        int sum = 0;
        // Convert to text, then add each decimal digit.
        // Time: O(d); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) sum += digits.charAt(i) - '0';
        System.out.println("Digit sum: " + sum);
    }
}
'@ '-1203' 'Digit sum: 6'
Add-Program $p DigitSumOP @'
import java.util.Scanner;

public class DigitSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        long sum = 0;
        // Remainders are between -9 and 9, so this also safely handles Long.MIN_VALUE.
        // Time: O(d); auxiliary space: O(1).
        while (n != 0) {
            sum += Math.abs(n % 10);
            n /= 10;
        }
        System.out.println("Digit sum: " + sum);
    }
}
'@ '-1203' 'Digit sum: 6'
Add-Program $p LargestDigitBF @'
import java.util.Scanner;

public class LargestDigitBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        String digits = Long.toString(n).replace("-", "");
        int[] values = new int[digits.length()];
        int largest = 0;
        // Store every digit before searching the array for the maximum.
        // Time: O(d); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) values[i] = digits.charAt(i) - '0';
        for (int value : values) if (value > largest) largest = value;
        System.out.println("Largest digit: " + largest);
    }
}
'@ '-9070' 'Largest digit: 9'
Add-Program $p LargestDigitOP @'
import java.util.Scanner;

public class LargestDigitOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        long remaining = n;
        int largest = 0;
        // Track the maximum as each digit is extracted.
        // Time: O(d); auxiliary space: O(1).
        while (remaining != 0) {
            int digit = (int) Math.abs(remaining % 10);
            if (digit > largest) largest = digit;
            remaining /= 10;
        }
        System.out.println("Largest digit: " + largest);
    }
}
'@ '-9070' 'Largest digit: 9'
Add-Program $p ArmstrongBF @'
import java.util.Scanner;

public class ArmstrongBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        boolean armstrong = n >= 0;
        String digits = Integer.toString(n).replace("-", "");
        int[] values = new int[digits.length()];
        long sum = 0;
        // Keep the digits, then calculate each digit's power with repeated multiplication.
        // Time: O(d^2); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) values[i] = digits.charAt(i) - '0';
        for (int value : values) {
            long power = 1;
            for (int j = 0; j < values.length; j++) power *= value;
            sum += power;
        }
        System.out.println("Armstrong: " + (armstrong && sum == n));
    }
}
'@ '153' 'Armstrong: true'
Add-Program $p ArmstrongOP @'
import java.util.Scanner;

public class ArmstrongOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        boolean armstrong = n >= 0;
        String text = Integer.toString(n);
        int digits = text.length();
        if (n < 0) digits--;
        int remaining = n;
        long sum = 0;
        // Extract each digit and add its digit-count power without storing a digit array.
        // Time: O(d); auxiliary space: O(1).
        while (remaining > 0) {
            int digit = remaining % 10;
            sum += (long) Math.pow(digit, digits);
            remaining /= 10;
        }
        System.out.println("Armstrong: " + (armstrong && sum == n));
    }
}
'@ '153' 'Armstrong: true'

$p = 'Part2_ArraySearching'
Add-Program $p DuplicateBF @'
import java.util.Scanner;

public class DuplicateBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        boolean duplicate = false;
        // Compare every distinct pair; values may be positive, negative, or repeated.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++)
                if (values[i] == values[j]) duplicate = true;
        System.out.println("Contains duplicate: " + duplicate);
    }
}
'@ "4`n4 -1 2 -1" 'Contains duplicate: true'
Add-Program $p DuplicateOP @'
import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class DuplicateOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Set<Integer> seen = new HashSet<>();
        boolean duplicate = false;
        // A value already in the set is a duplicate.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (!seen.add(value)) duplicate = true;
        }
        System.out.println("Contains duplicate: " + duplicate);
    }
}
'@ "4`n4 -1 2 -1" 'Contains duplicate: true'
Add-Program $p SecondLargestBF @'
import java.util.Arrays;
import java.util.Scanner;

public class SecondLargestBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Arrays.sort(values);
        Integer answer = null;
        // Scan the sorted array from the end, skipping repeated maximum values.
        // Time: O(n log n); auxiliary space: O(1) algorithmically (sort implementation may use space).
        for (int i = n - 2; i >= 0; i--) {
            if (values[i] != values[n - 1]) { answer = values[i]; break; }
        }
        System.out.println("Second-largest distinct: " + (answer == null ? "not found" : answer));
    }
}
'@ "4`n5 1 5 3" 'Second-largest distinct: 3'
Add-Program $p SecondLargestOP @'
import java.util.Scanner;

public class SecondLargestOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Integer largest = null;
        Integer second = null;
        // Update the two distinct largest values in one pass.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (largest == null || value > largest) {
                if (largest != null) second = largest;
                largest = value;
            } else if (value != largest && (second == null || value > second)) {
                second = value;
            }
        }
        System.out.println("Second-largest distinct: " + (second == null ? "not found" : second));
    }
}
'@ "4`n5 1 5 3" 'Second-largest distinct: 3'
Add-Program $p MissingNumBF @'
import java.util.Scanner;

public class MissingNumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n - 1];
        for (int i = 0; i < values.length; i++) values[i] = scanner.nextInt();
        int missing = -1;
        // For each value in 1..N, scan the supplied array for it.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int candidate = 1; candidate <= n; candidate++) {
            boolean found = false;
            for (int value : values) if (value == candidate) found = true;
            if (!found) { missing = candidate; break; }
        }
        System.out.println("Missing number: " + missing);
    }
}
'@ "5`n1 2 4 5" 'Missing number: 3'
Add-Program $p MissingNumOP @'
import java.util.Scanner;

public class MissingNumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long expectedSum = (long) n * (n + 1) / 2;
        long actualSum = 0;
        // The input is N followed by N-1 distinct values drawn from 1 through N.
        // Time: O(n) including reading the input (O(1) arithmetic after input); auxiliary space: O(1).
        for (int i = 0; i < n - 1; i++) actualSum += scanner.nextInt();
        System.out.println("Missing number: " + (expectedSum - actualSum));
    }
}
'@ "5`n1 2 4 5" 'Missing number: 3'
Add-Program $p FirstRepeatBF @'
import java.util.Scanner;

public class FirstRepeatBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Integer answer = null;
        // Select the earliest original position that has a matching later value.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n && answer == null; i++)
            for (int j = i + 1; j < n; j++)
                if (values[i] == values[j]) { answer = values[i]; break; }
        System.out.println("First repeating: " + (answer == null ? "none" : answer));
    }
}
'@ "7`n10 5 3 4 3 5 6" 'First repeating: 5'
Add-Program $p FirstRepeatOP @'
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class FirstRepeatOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        Map<Integer, Integer> counts = new HashMap<>();
        for (int i = 0; i < n; i++) {
            values[i] = scanner.nextInt();
            counts.put(values[i], counts.getOrDefault(values[i], 0) + 1);
        }
        Integer answer = null;
        // Frequencies locate repeats; the second pass preserves original first-occurrence order.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int value : values) if (counts.get(value) > 1) { answer = value; break; }
        System.out.println("First repeating: " + (answer == null ? "none" : answer));
    }
}
'@ "7`n10 5 3 4 3 5 6" 'First repeating: 5'
Add-Program $p FrequencyBF @'
import java.util.Scanner;

public class FrequencyBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int target = scanner.nextInt();
        int count = 0;
        // Scan the entire array for this one requested value.
        // Time: O(n) per query; auxiliary space: O(n), including the stored input array.
        for (int value : values) if (value == target) count++;
        System.out.println("Frequency of " + target + ": " + count);
    }
}
'@ "5`n1 2 2 3 2`n2" 'Frequency of 2: 3'
Add-Program $p FrequencyOP @'
import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class FrequencyOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Map<Integer, Integer> counts = new HashMap<>();
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            counts.put(value, counts.getOrDefault(value, 0) + 1);
        }
        int queries = scanner.nextInt();
        // Precompute once, then answer each query with a map lookup.
        // Time: O(n) expected preprocessing and O(1) expected per query; auxiliary space: O(n).
        for (int i = 0; i < queries; i++) {
            int target = scanner.nextInt();
            System.out.println("Frequency of " + target + ": " + counts.getOrDefault(target, 0));
        }
    }
}
'@ "5`n1 2 2 3 2`n3`n2 4 1" "Frequency of 2: 3`nFrequency of 4: 0`nFrequency of 1: 1"

$p = 'Part3_ArrayManipulation'
Add-Program $p MoveZerosBF @'
import java.util.Arrays;
import java.util.Scanner;

public class MoveZerosBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int[] result = new int[n];
        int next = 0;
        // Copy non-zero elements in order; the new array is zero-filled.
        // Time: O(n); auxiliary space: O(n).
        for (int value : values) if (value != 0) result[next++] = value;
        System.out.println("Array: " + Arrays.toString(result));
    }
}
'@ "5`n0 1 0 3 12" 'Array: [1, 3, 12, 0, 0]'
Add-Program $p MoveZerosOP @'
import java.util.Arrays;
import java.util.Scanner;

public class MoveZerosOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int next = 0;
        // Stable write pointer keeps non-zero elements in their original order.
        // Time: O(n); auxiliary space: O(1), modifying the input array.
        for (int value : values) if (value != 0) values[next++] = value;
        while (next < n) values[next++] = 0;
        System.out.println("Array: " + Arrays.toString(values));
    }
}
'@ "5`n0 1 0 3 12" 'Array: [1, 3, 12, 0, 0]'
Add-Program $p ReverseArrayBF @'
import java.util.Arrays;
import java.util.Scanner;

public class ReverseArrayBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int[] reversed = new int[n];
        // Copy each input value into the mirrored position of a new array.
        // Time: O(n); auxiliary space: O(n).
        for (int i = 0; i < n; i++) reversed[n - 1 - i] = values[i];
        System.out.println("Array: " + Arrays.toString(reversed));
    }
}
'@ "5`n1 2 3 4 5" 'Array: [5, 4, 3, 2, 1]'
Add-Program $p ReverseArrayOP @'
import java.util.Arrays;
import java.util.Scanner;

public class ReverseArrayOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        // Swap matching elements from the two ends until the pointers meet.
        // Time: O(n); auxiliary space: O(1).
        for (int left = 0, right = n - 1; left < right; left++, right--) {
            int temp = values[left];
            values[left] = values[right];
            values[right] = temp;
        }
        System.out.println("Array: " + Arrays.toString(values));
    }
}
'@ "5`n1 2 3 4 5" 'Array: [5, 4, 3, 2, 1]'
Add-Program $p RemoveDuplicatesBF @'
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class RemoveDuplicatesBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        List<Integer> unique = new ArrayList<>();
        // For each sorted value, search the output built so far before appending.
        // Time: O(n^2); auxiliary space: O(n).
        for (int value : values) {
            boolean found = false;
            for (int kept : unique) if (kept == value) found = true;
            if (!found) unique.add(value);
        }
        System.out.println("Unique sorted values: " + unique);
    }
}
'@ "5`n1 1 2 2 3" 'Unique sorted values: [1, 2, 3]'
Add-Program $p RemoveDuplicatesOP @'
import java.util.Arrays;
import java.util.Scanner;

public class RemoveDuplicatesOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int uniqueCount = 0;
        // Sorted input places equal values together; write one copy of each value in-place.
        // Time: O(n); auxiliary space: O(1).
        for (int value : values) {
            if (uniqueCount == 0 || values[uniqueCount - 1] != value) values[uniqueCount++] = value;
        }
        System.out.println("Unique sorted values: " + Arrays.toString(Arrays.copyOf(values, uniqueCount)));
    }
}
'@ "5`n1 1 2 2 3" 'Unique sorted values: [1, 2, 3]'
Add-Program $p IntersectionBF @'
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class IntersectionBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        boolean[] used = new boolean[m];
        List<Integer> result = new ArrayList<>();
        // Match each first-array occurrence to one unused equal value in the second array.
        // Time: O(n*m); auxiliary space: O(m + r), where r is the output size.
        for (int value : first) {
            for (int j = 0; j < m; j++) {
                if (!used[j] && second[j] == value) {
                    used[j] = true;
                    result.add(value);
                    break;
                }
            }
        }
        System.out.println("Intersection (multiset): " + result);
    }
}
'@ "5`n1 2 2 3 4`n4`n2 2 4 4" 'Intersection (multiset): [2, 2, 4]'
Add-Program $p IntersectionOP @'
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Scanner;

public class IntersectionOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        Map<Integer, Integer> remaining = new HashMap<>();
        for (int i = 0; i < m; i++) {
            int value = scanner.nextInt();
            remaining.put(value, remaining.getOrDefault(value, 0) + 1);
        }
        List<Integer> result = new ArrayList<>();
        // Consume one frequency for each match; preserves first-array order and multiplicity.
        // Time: O(n+m) expected; auxiliary space: O(m+r), where r is the output size.
        for (int value : first) {
            int count = remaining.getOrDefault(value, 0);
            if (count > 0) {
                result.add(value);
                remaining.put(value, count - 1);
            }
        }
        System.out.println("Intersection (multiset): " + result);
    }
}
'@ "5`n1 2 2 3 4`n4`n2 2 4 4" 'Intersection (multiset): [2, 2, 4]'
Add-Program $p MergeSortedBF @'
import java.util.Arrays;
import java.util.Scanner;

public class MergeSortedBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        int[] result = new int[n + m];
        System.arraycopy(first, 0, result, 0, n);
        System.arraycopy(second, 0, result, n, m);
        // Concatenate, then sort the complete result.
        // Time: O((n+m) log(n+m)); auxiliary space: O(n+m).
        Arrays.sort(result);
        System.out.println("Merged: " + Arrays.toString(result));
    }
}
'@ "3`n1 4 7`n3`n2 3 8" 'Merged: [1, 2, 3, 4, 7, 8]'
Add-Program $p MergeSortedOP @'
import java.util.Arrays;
import java.util.Scanner;

public class MergeSortedOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        int[] result = new int[n + m];
        int i = 0, j = 0, k = 0;
        // Repeatedly copy the smaller front value; append remaining values afterward.
        // Time: O(n+m); auxiliary space: O(n+m) for the merged result.
        while (i < n && j < m) result[k++] = first[i] <= second[j] ? first[i++] : second[j++];
        while (i < n) result[k++] = first[i++];
        while (j < m) result[k++] = second[j++];
        System.out.println("Merged: " + Arrays.toString(result));
    }
}
'@ "3`n1 4 7`n3`n2 3 8" 'Merged: [1, 2, 3, 4, 7, 8]'

$p = 'Part4_PairsSubarrays'
Add-Program $p PairSumBF @'
import java.util.Scanner;

public class PairSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        long target = scanner.nextLong();
        boolean found = false;
        // Test every pair of distinct positions.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n && !found; i++)
            for (int j = i + 1; j < n; j++)
                if ((long) values[i] + values[j] == target) {
                    System.out.println("Pair: " + values[i] + ", " + values[j]);
                    found = true;
                    break;
                }
        if (!found) System.out.println("Pair: no solution");
    }
}
'@ "4`n2 7 11 15`n9" 'Pair: 2, 7'
Add-Program $p PairSumOP @'
import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class PairSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Set<Long> seen = new HashSet<>();
        long target = 0;
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        target = scanner.nextLong();
        boolean found = false;
        // Store previous values and look up the complement for each value.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int value : values) {
            long complement = target - value;
            if (seen.contains(complement)) {
                System.out.println("Pair: " + complement + ", " + value);
                found = true;
                break;
            }
            seen.add((long) value);
        }
        if (!found) System.out.println("Pair: no solution");
    }
}
'@ "4`n2 7 11 15`n9" 'Pair: 2, 7'
Add-Program $p PairDiffBF @'
import java.util.Scanner;

public class PairDiffBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        long k = scanner.nextLong();
        boolean found = false;
        // K is a non-negative absolute difference; use long arithmetic to avoid int overflow.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n && !found; i++)
            for (int j = i + 1; j < n; j++)
                if (Math.abs((long) values[i] - values[j]) == k) { found = true; break; }
        System.out.println("Pair with difference " + k + ": " + found);
    }
}
'@ "4`n1 5 3 4`n2" 'Pair with difference 2: true'
Add-Program $p PairDiffOP @'
import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class PairDiffOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        long k = scanner.nextLong();
        Set<Integer> seen = new HashSet<>();
        boolean found = false;
        // For K=0, a repeated value is required; otherwise check both difference directions.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int value : values) {
            if (k == 0 ? seen.contains(value)
                    : seen.contains((long) value + k) || seen.contains((long) value - k)) found = true;
            seen.add(value);
        }
        System.out.println("Pair with difference " + k + ": " + found);
    }
}
'@ "4`n1 5 3 4`n2" 'Pair with difference 2: true'
Add-Program $p MaxPairSumBF @'
import java.util.Scanner;

public class MaxPairSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Long maximum = null;
        // Check all pairs of distinct positions. Long sums safely hold two int values.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++) {
                long sum = (long) values[i] + values[j];
                if (maximum == null || sum > maximum) maximum = sum;
            }
        System.out.println("Maximum pair sum: " + (maximum == null ? "not enough elements" : maximum));
    }
}
'@ "3`n-8 -3 -5" 'Maximum pair sum: -8'
Add-Program $p MaxPairSumOP @'
import java.util.Scanner;

public class MaxPairSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Integer largest = null, second = null;
        // Keep the two largest values; equal values still represent different positions.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (largest == null || value >= largest) {
                second = largest;
                largest = value;
            } else if (second == null || value > second) second = value;
        }
        String result = second == null ? "not enough elements" : Long.toString((long) largest + second);
        System.out.println("Maximum pair sum: " + result);
    }
}
'@ "3`n-8 -3 -5" 'Maximum pair sum: -8'
Add-Program $p MaxSubarrayBF @'
import java.util.Scanner;

public class MaxSubarrayBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Long best = null;
        // Enumerate every subarray and recalculate its sum from scratch.
        // Time: O(n^3); auxiliary space: O(1), excluding the input array.
        for (int start = 0; start < n; start++)
            for (int end = start; end < n; end++) {
                long sum = 0;
                for (int i = start; i <= end; i++) sum += values[i];
                if (best == null || sum > best) best = sum;
            }
        System.out.println("Maximum subarray sum: " + (best == null ? "empty array" : best));
    }
}
'@ "9`n-2 1 -3 4 -1 2 1 -5 4" 'Maximum subarray sum: 6'
Add-Program $p MaxSubarrayOP @'
import java.util.Scanner;

public class MaxSubarrayOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        if (n == 0) {
            System.out.println("Maximum subarray sum: empty array");
            return;
        }
        long current = scanner.nextInt();
        long best = current;
        // Kadane's algorithm starts with the first value, so all-negative arrays work.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 1; i < n; i++) {
            long value = scanner.nextInt();
            current = Math.max(value, current + value);
            best = Math.max(best, current);
        }
        System.out.println("Maximum subarray sum: " + best);
    }
}
'@ "9`n-2 1 -3 4 -1 2 1 -5 4" 'Maximum subarray sum: 6'
Add-Program $p EquilibriumBF @'
import java.util.Scanner;

public class EquilibriumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int answer = -1;
        // Recalculate the sums on each side of each candidate index.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n; i++) {
            long left = 0, right = 0;
            for (int j = 0; j < i; j++) left += values[j];
            for (int j = i + 1; j < n; j++) right += values[j];
            if (left == right) { answer = i; break; }
        }
        System.out.println("Equilibrium index: " + (answer < 0 ? "none" : answer));
    }
}
'@ "5`n1 3 5 2 2" 'Equilibrium index: 2'
Add-Program $p EquilibriumOP @'
import java.util.Scanner;

public class EquilibriumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        long total = 0;
        for (int i = 0; i < n; i++) { values[i] = scanner.nextInt(); total += values[i]; }
        long left = 0;
        int answer = -1;
        // Subtract the current value from the right total as we advance.
        // Time: O(n); auxiliary space: O(n), excluding the stored input required for a second pass.
        for (int i = 0; i < n; i++) {
            total -= values[i];
            if (left == total) { answer = i; break; }
            left += values[i];
        }
        System.out.println("Equilibrium index: " + (answer < 0 ? "none" : answer));
    }
}
'@ "5`n1 3 5 2 2" 'Equilibrium index: 2'

$p = 'Part5_Strings'
Add-Program $p AnagramBF @'
import java.util.Scanner;

public class AnagramBF {
    private static String clean(String value) {
        return value.replaceAll("\\s", "").toLowerCase();
    }
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String first = clean(scanner.nextLine());
        String second = clean(scanner.nextLine());
        boolean anagram = first.length() == second.length();
        // For each character, count its occurrences in both normalized strings.
        // Time: O(n^2); auxiliary space: O(n) for normalized strings.
        for (int i = 0; anagram && i < first.length(); i++) {
            char current = first.charAt(i);
            int left = 0, right = 0;
            for (int j = 0; j < first.length(); j++) if (first.charAt(j) == current) left++;
            for (int j = 0; j < second.length(); j++) if (second.charAt(j) == current) right++;
            if (left != right) anagram = false;
        }
        System.out.println("Anagrams: " + anagram);
    }
}
'@ "Dormitory`nDirty room" 'Anagrams: true'
Add-Program $p AnagramOP @'
import java.util.Scanner;

public class AnagramOP {
    private static String clean(String value) {
        return value.replaceAll("\\s", "").toLowerCase();
    }
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String first = clean(scanner.nextLine());
        String second = clean(scanner.nextLine());
        boolean anagram = first.length() == second.length();
        int[] counts = new int[Character.MAX_VALUE + 1];
        // Count UTF-16 characters in one string and cancel them with the other.
        // Time: O(n+m); auxiliary space: O(1) fixed-size frequency array.
        if (anagram) {
            for (int i = 0; i < first.length(); i++) counts[first.charAt(i)]++;
            for (int i = 0; i < second.length(); i++) if (--counts[second.charAt(i)] < 0) anagram = false;
        }
        System.out.println("Anagrams: " + anagram);
    }
}
'@ "Dormitory`nDirty room" 'Anagrams: true'
Add-Program $p FirstUniqueBF @'
import java.util.Scanner;

public class FirstUniqueBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        Character answer = null;
        // Count each character by scanning the complete input string.
        // Time: O(n^2); auxiliary space: O(1), excluding the input string.
        for (int i = 0; i < text.length(); i++) {
            int count = 0;
            for (int j = 0; j < text.length(); j++) if (text.charAt(i) == text.charAt(j)) count++;
            if (count == 1) { answer = text.charAt(i); break; }
        }
        System.out.println("First non-repeating: " + (answer == null ? "none" : answer));
    }
}
'@ 'swiss' 'First non-repeating: w'
Add-Program $p FirstUniqueOP @'
import java.util.Scanner;

public class FirstUniqueOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int[] counts = new int[Character.MAX_VALUE + 1];
        // Count once, then find the earliest character whose count is one.
        // Time: O(n); auxiliary space: O(1) fixed-size frequency array.
        for (int i = 0; i < text.length(); i++) counts[text.charAt(i)]++;
        Character answer = null;
        for (int i = 0; i < text.length(); i++)
            if (counts[text.charAt(i)] == 1) { answer = text.charAt(i); break; }
        System.out.println("First non-repeating: " + (answer == null ? "none" : answer));
    }
}
'@ 'swiss' 'First non-repeating: w'
Add-Program $p VowelCountBF @'
import java.util.Scanner;

public class VowelCountBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine().toLowerCase();
        int count = 0;
        // Compare each character to each of the five vowels.
        // Time: O(n); auxiliary space: O(n) for the lowercase copy.
        for (int i = 0; i < text.length(); i++)
            for (char vowel : new char[] {'a', 'e', 'i', 'o', 'u'})
                if (text.charAt(i) == vowel) count++;
        System.out.println("Vowel count: " + count);
    }
}
'@ 'Education' 'Vowel count: 5'
Add-Program $p VowelCountOP @'
import java.util.Scanner;

public class VowelCountOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int count = 0;
        // Check every character once; the comparison accepts uppercase and lowercase vowels.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < text.length(); i++) {
            char ch = Character.toLowerCase(text.charAt(i));
            if (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u') count++;
        }
        System.out.println("Vowel count: " + count);
    }
}
'@ 'Education' 'Vowel count: 5'
Add-Program $p RemoveDupCharsBF @'
import java.util.Scanner;

public class RemoveDupCharsBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        StringBuilder result = new StringBuilder();
        // Search the kept prefix before appending each character.
        // Time: O(n^2); auxiliary space: O(n) for the result.
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (result.indexOf(String.valueOf(ch)) < 0) result.append(ch);
        }
        System.out.println("Without duplicates: " + result);
    }
}
'@ 'programming' 'Without duplicates: progamin'
Add-Program $p RemoveDupCharsOP @'
import java.util.Scanner;

public class RemoveDupCharsOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        boolean[] seen = new boolean[Character.MAX_VALUE + 1];
        StringBuilder result = new StringBuilder();
        // Record each UTF-16 character and append only its first occurrence.
        // Time: O(n); auxiliary space: O(1) fixed-size table plus output.
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (!seen[ch]) { seen[ch] = true; result.append(ch); }
        }
        System.out.println("Without duplicates: " + result);
    }
}
'@ 'programming' 'Without duplicates: progamin'
Add-Program $p StringPalBF @'
import java.util.Scanner;

public class StringPalBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String original = scanner.nextLine();
        String normalized = original.replaceAll("\\s", "").toLowerCase();
        String reversed = new StringBuilder(normalized).reverse().toString();
        // Policy: ignore whitespace and letter case; compare the normalized reverse.
        // Time: O(n); auxiliary space: O(n).
        System.out.println("Palindrome: " + normalized.equals(reversed));
    }
}
'@ 'A man a plan a canal Panama' 'Palindrome: true'
Add-Program $p StringPalOP @'
import java.util.Scanner;

public class StringPalOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int left = 0, right = text.length() - 1;
        boolean palindrome = true;
        // Policy: ignore whitespace and letter case; compare characters from both ends.
        // Time: O(n); auxiliary space: O(1).
        while (left < right) {
            while (left < right && Character.isWhitespace(text.charAt(left))) left++;
            while (left < right && Character.isWhitespace(text.charAt(right))) right--;
            if (Character.toLowerCase(text.charAt(left)) != Character.toLowerCase(text.charAt(right)))
                palindrome = false;
            left++;
            right--;
        }
        System.out.println("Palindrome: " + palindrome);
    }
}
'@ 'A man a plan a canal Panama' 'Palindrome: true'

$p = 'Part6_Mathematics'
Add-Program $p GcdBF @'
import java.util.Scanner;

public class GcdBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = scanner.nextLong(), b = scanner.nextLong();
        long first = Math.abs(a), second = Math.abs(b);
        long limit = Math.min(first, second), gcd = 0;
        // Test every positive candidate divisor through the smaller magnitude.
        // Time: O(min(|a|,|b|)); auxiliary space: O(1).
        for (long candidate = 1; candidate <= limit; candidate++)
            if (first % candidate == 0 && second % candidate == 0) gcd = candidate;
        System.out.println("GCD: " + gcd);
    }
}
'@ '-48 18' 'GCD: 6'
Add-Program $p GcdOP @'
import java.util.Scanner;

public class GcdOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs(scanner.nextLong()), b = Math.abs(scanner.nextLong());
        // Euclid's rule replaces the pair (a,b) with (b,a mod b).
        // Time: O(log(min(|a|,|b|))); auxiliary space: O(1).
        while (b != 0) {
            long remainder = a % b;
            a = b;
            b = remainder;
        }
        System.out.println("GCD: " + a);
    }
}
'@ '-48 18' 'GCD: 6'
Add-Program $p LcmBF @'
import java.util.Scanner;

public class LcmBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs((long) scanner.nextInt());
        long b = Math.abs((long) scanner.nextInt());
        long lcm = 0;
        // Zero has LCM zero; otherwise test successive multiples of the larger magnitude.
        // Time: O(a*b) worst case; auxiliary space: O(1).
        if (a != 0 && b != 0) {
            long candidate = Math.max(a, b);
            while (candidate % a != 0 || candidate % b != 0) candidate += Math.max(a, b);
            lcm = candidate;
        }
        System.out.println("LCM: " + lcm);
    }
}
'@ '12 18' 'LCM: 36'
Add-Program $p LcmOP @'
import java.util.Scanner;

public class LcmOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs((long) scanner.nextInt());
        long b = Math.abs((long) scanner.nextInt());
        long x = a, y = b;
        // Divide before multiplying. Int inputs keep the exact result within a long.
        // Time: O(log(min(a,b))); auxiliary space: O(1).
        while (y != 0) {
            long remainder = x % y;
            x = y;
            y = remainder;
        }
        long lcm = (a == 0 || b == 0) ? 0 : (a / x) * b;
        System.out.println("LCM: " + lcm);
    }
}
'@ '12 18' 'LCM: 36'
Add-Program $p PerfectNumBF @'
import java.util.Scanner;

public class PerfectNumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long sum = 0;
        // A perfect number must exceed 1; add every proper divisor.
        // Time: O(n); auxiliary space: O(1).
        if (n > 1) for (int i = 1; i < n; i++) if (n % i == 0) sum += i;
        System.out.println("Perfect: " + (n > 1 && sum == n));
    }
}
'@ '28' 'Perfect: true'
Add-Program $p PerfectNumOP @'
import java.util.Scanner;

public class PerfectNumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long sum = 1;
        // Divisors occur in pairs; check one member of each pair up to sqrt(n).
        // Time: O(sqrt(n)); auxiliary space: O(1).
        if (n <= 1) sum = 0;
        else for (int i = 2; i <= n / i; i++) {
            if (n % i == 0) {
                sum += i;
                if (i != n / i) sum += n / i;
            }
        }
        System.out.println("Perfect: " + (n > 1 && sum == n));
    }
}
'@ '28' 'Perfect: true'
Add-Program $p NaturalSumBF @'
import java.util.Scanner;

public class NaturalSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        if (n < 0) {
            System.out.println("Sum: invalid N");
            return;
        }
        long sum = 0;
        // Add each natural number from 1 through N.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 1; i <= n; i++) sum += i;
        System.out.println("Sum: " + sum);
    }
}
'@ '10' 'Sum: 55'
Add-Program $p NaturalSumOP @'
import java.util.Scanner;

public class NaturalSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        if (n < 0) {
            System.out.println("Sum: invalid N");
            return;
        }
        long first = n, second = (long) n + 1;
        // Divide the even factor before multiplying; long safely stores an int N result.
        // Time: O(1); auxiliary space: O(1).
        if (first % 2 == 0) first /= 2;
        else second /= 2;
        System.out.println("Sum: " + (first * second));
    }
}
'@ '10' 'Sum: 55'
Add-Program $p PowerTwoBF @'
import java.util.Scanner;

public class PowerTwoBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean power = n > 0;
        // Repeatedly divide positive even values by two.
        // Time: O(log n); auxiliary space: O(1).
        while (power && n > 1) {
            if (n % 2 != 0) power = false;
            else n /= 2;
        }
        System.out.println("Power of two: " + power);
    }
}
'@ '16' 'Power of two: true'
Add-Program $p PowerTwoOP @'
import java.util.Scanner;

public class PowerTwoOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        // A positive power of two has exactly one set bit.
        // Time: O(1); auxiliary space: O(1).
        boolean power = n > 0 && (n & (n - 1)) == 0;
        System.out.println("Power of two: " + power);
    }
}
'@ '16' 'Power of two: true'

if ($programs.Count -ne 60) { throw "Expected 60 programs; generated metadata contains $($programs.Count)." }
foreach ($program in $programs.Values) {
    $partDir = Join-Path $root $program.Part
    [IO.File]::WriteAllText((Join-Path $partDir ($program.Name + '.java')), $program.Code, [Text.Encoding]::UTF8)
    [IO.File]::WriteAllText((Join-Path (Join-Path $root 'tests') ($program.Name + '.in')), $program.Input + "`r`n", [Text.Encoding]::UTF8)
    [IO.File]::WriteAllText((Join-Path (Join-Path $root 'tests') ($program.Name + '.expected')), $program.Expected + "`r`n", [Text.Encoding]::UTF8)
}

$runScript = @'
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
    $messages = & $javac.Source -encoding UTF-8 -d $outDir $source.FullName 2>&1
    $exitCode = $LASTEXITCODE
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
    $actual = [regex]::Replace($stdout, '\s+$', '')
    $expected = [regex]::Replace([IO.File]::ReadAllText($expectedPath), '\s+$', '')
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
'@
[IO.File]::WriteAllText((Join-Path $root 'run_all.ps1'), $runScript, [Text.Encoding]::UTF8)

$guide = @'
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
All generated `.class` files are under `out`. Since these examples use the default package, a class can be launched with `java -cp out ClassName`.

## Troubleshoot compilation
- Confirm `java -version` and `javac -version` both succeed in the VS Code terminal.
- Check that the public class name matches the `.java` filename exactly.
- Read the compiler's first reported file and line number; fix that source, then rerun `.\run_all.ps1`.
- Use `javac -encoding UTF-8 -d out .\PartX_Folder\ClassName.java` to compile one file.
- No Maven, Gradle, or external libraries are required.
'@
[IO.File]::WriteAllText((Join-Path $root 'RUN_GUIDE.md'), $guide, [Text.Encoding]::UTF8)

$questions = @(
    @{ N=1; Part='Part1_BasicNumbers'; Title='Check whether a number is prime.'; BF='PrimeBF'; OP='PrimeOP'; BFA='Check divisibility from 2 to N-1.'; OPA='Check divisibility only up to √N.'; BFT='O(n)'; OPT='O(√n)'; BFS='O(1)'; OPS='O(1)'; Logic='Try every divisor in the brute-force file. The optimized file stops once i exceeds n/i, which is an overflow-safe square-root boundary.'; ExIn='1'; ExOut='Prime: false' },
    @{ N=2; Part='Part1_BasicNumbers'; Title='Check whether a number is a palindrome.'; BF='NumPalBF'; OP='NumPalOP'; BFA='Reverse the number and compare.'; OPA='Compare first and last digits by removing them iteratively.'; BFT='O(d)'; OPT='O(d)'; BFS='O(d)'; OPS='O(1)'; Logic='Negative numbers are not palindromes; zero is. The brute-force version reverses decimal text to avoid overflow. The optimized version strips outer digits.'; ExIn='0'; ExOut='Palindrome: true' },
    @{ N=3; Part='Part1_BasicNumbers'; Title='Find the sum of digits of a number.'; BF='DigitSumBF'; OP='DigitSumOP'; BFA='Convert number into a string and iterate through characters.'; OPA='Extract digits using `% 10` and `/ 10`.'; BFT='O(d)'; OPT='O(d)'; BFS='O(d)'; OPS='O(1)'; Logic='Both treat the sign as not part of the digit sum. The optimized remainder operation also handles the minimum long value safely.'; ExIn='-1203'; ExOut='Digit sum: 6' },
    @{ N=4; Part='Part1_BasicNumbers'; Title='Find the largest digit in a number.'; BF='LargestDigitBF'; OP='LargestDigitOP'; BFA='Store all digits in an array and find the maximum.'; OPA='Find the maximum while extracting digits.'; BFT='O(d)'; OPT='O(d)'; BFS='O(d)'; OPS='O(1)'; Logic='Both inspect the absolute decimal digits; zero has largest digit zero.'; ExIn='-9070'; ExOut='Largest digit: 9' },
    @{ N=5; Part='Part1_BasicNumbers'; Title='Check whether a number is an Armstrong number.'; BF='ArmstrongBF'; OP='ArmstrongOP'; BFA='Extract digits and calculate powers using a separate digit array.'; OPA='Calculate digit powers while extracting digits without storing them.'; BFT='O(d²)'; OPT='O(d)'; BFS='O(d)'; OPS='O(1)'; Logic='Raise each digit to the total number of digits and compare the sum to the original non-negative integer. Examples with one and multiple digits are handled.'; ExIn='153'; ExOut='Armstrong: true' },
    @{ N=6; Part='Part2_ArraySearching'; Title='Find whether an array contains duplicate elements.'; BF='DuplicateBF'; OP='DuplicateOP'; BFA='Compare every pair using nested loops.'; OPA='Use HashSet to track visited elements.'; BFT='O(n²)'; OPT='O(n) expected'; BFS='O(1)'; OPS='O(n)'; Logic='Compare all pairs or stop remembering new values in a set. Negative and repeated integers are treated like all other values.'; ExIn='4`n4 -1 2 -1'; ExOut='Contains duplicate: true' },
    @{ N=7; Part='Part2_ArraySearching'; Title='Find the second-largest distinct element in an array.'; BF='SecondLargestBF'; OP='SecondLargestOP'; BFA='Sort the array and find the second-largest distinct value.'; OPA='Find the largest and second-largest in one traversal.'; BFT='O(n log n)'; OPT='O(n)'; BFS='O(1) algorithmic'; OPS='O(1)'; Logic='Duplicates of the maximum are skipped. If fewer than two distinct values exist, print not found.'; ExIn='4`n5 1 5 3'; ExOut='Second-largest distinct: 3' },
    @{ N=8; Part='Part2_ArraySearching'; Title='Find the missing number from 1 to N.'; BF='MissingNumBF'; OP='MissingNumOP'; BFA='Check each number from 1 to N against the array.'; OPA='Use the mathematical sum formula.'; BFT='O(n²)'; OPT='O(1) arithmetic'; BFS='O(1)'; OPS='O(1)'; Logic='Input is N followed by N-1 distinct array values from 1 through N, with exactly one missing. Optimized program uses a long sum.'; ExIn='5`n1 2 4 5'; ExOut='Missing number: 3' },
    @{ N=9; Part='Part2_ArraySearching'; Title='Find the first repeating element in an array.'; BF='FirstRepeatBF'; OP='FirstRepeatOP'; BFA='Compare each element with the remaining elements.'; OPA='Use HashMap to track frequencies and find the first repeating element.'; BFT='O(n²)'; OPT='O(n) expected'; BFS='O(1)'; OPS='O(n)'; Logic='“First” means the repeated value whose first occurrence is earliest in the original array. If no value repeats, print none.'; ExIn='7`n10 5 3 4 3 5 6'; ExOut='First repeating: 5' },
    @{ N=10; Part='Part2_ArraySearching'; Title='Find the frequency of a given element in an array.'; BF='FrequencyBF'; OP='FrequencyOP'; BFA='Count occurrences using a loop.'; OPA='Use a frequency map when multiple frequency queries are required.'; BFT='O(n) per query'; OPT='O(n) preprocessing, O(1) expected per query'; BFS='O(n) including input'; OPS='O(n)'; Logic='Brute force input is n, n values, one target. Optimized input is n, n values, query count, then all query values; the map is built once.'; ExIn='5`n1 2 2 3 2`n3`n2 4 1'; ExOut='Frequency of 2: 3; Frequency of 4: 0; Frequency of 1: 1' },
    @{ N=11; Part='Part3_ArrayManipulation'; Title='Move all zeros to the end of an array.'; BF='MoveZerosBF'; OP='MoveZerosOP'; BFA='Create a new array and copy non-zero elements followed by zeros.'; OPA='Use the two-pointer technique in-place.'; BFT='O(n)'; OPT='O(n)'; BFS='O(n)'; OPS='O(1)'; Logic='Both preserve the relative order of non-zero values. The optimized version writes non-zeros forward and fills the remainder with zeros.'; ExIn='5`n0 1 0 3 12'; ExOut='Array: [1, 3, 12, 0, 0]' },
    @{ N=12; Part='Part3_ArrayManipulation'; Title='Reverse an array.'; BF='ReverseArrayBF'; OP='ReverseArrayOP'; BFA='Create another array and copy elements in reverse order.'; OPA='Use two pointers and swap elements in-place.'; BFT='O(n)'; OPT='O(n)'; BFS='O(n)'; OPS='O(1)'; Logic='The brute-force version writes elements into mirrored indices in a new array. The optimized version swaps the ends moving inward.'; ExIn='5`n1 2 3 4 5'; ExOut='Array: [5, 4, 3, 2, 1]' },
    @{ N=13; Part='Part3_ArrayManipulation'; Title='Remove duplicate elements from a sorted array.'; BF='RemoveDuplicatesBF'; OP='RemoveDuplicatesOP'; BFA='Use another array and check whether each element is already present.'; OPA='Use the two-pointer technique.'; BFT='O(n²)'; OPT='O(n)'; BFS='O(n)'; OPS='O(1)'; Logic='Input must be sorted. Both keep one copy of every value and preserve the sorted order.'; ExIn='5`n1 1 2 2 3'; ExOut='Unique sorted values: [1, 2, 3]' },
    @{ N=14; Part='Part3_ArrayManipulation'; Title='Find the intersection of two arrays.'; BF='IntersectionBF'; OP='IntersectionOP'; BFA='Compare every element of the first array with every element of the second array.'; OPA='Use HashSet to find common elements.'; BFT='O(n × m)'; OPT='O(n + m) expected'; BFS='O(m+r)'; OPS='O(m+r)'; Logic='Convention: multiset intersection—each shared value appears min(count in first, count in second) times, in first-array order. A frequency map is used in the optimized version to preserve that convention.'; ExIn='5`n1 2 2 3 4`n4`n2 2 4 4'; ExOut='Intersection (multiset): [2, 2, 4]' },
    @{ N=15; Part='Part3_ArrayManipulation'; Title='Merge two sorted arrays.'; BF='MergeSortedBF'; OP='MergeSortedOP'; BFA='Merge into a new array and sort the result.'; OPA='Use two pointers to merge in sorted order.'; BFT='O((n + m) log(n + m))'; OPT='O(n + m)'; BFS='O(n+m)'; OPS='O(n+m)'; Logic='Both inputs are expected to be sorted ascending. The optimized version takes the smaller current value from the two arrays.'; ExIn='3`n1 4 7`n3`n2 3 8'; ExOut='Merged: [1, 2, 3, 4, 7, 8]' },
    @{ N=16; Part='Part4_PairsSubarrays'; Title='Find two elements whose sum equals a target.'; BF='PairSumBF'; OP='PairSumOP'; BFA='Check every possible pair.'; OPA='Use HashSet to find the complement.'; BFT='O(n²)'; OPT='O(n) expected'; BFS='O(1)'; OPS='O(n)'; Logic='Only distinct array positions may form a pair. Prints the first discovered pair or no solution.'; ExIn='4`n2 7 11 15`n9'; ExOut='Pair: 2, 7' },
    @{ N=17; Part='Part4_PairsSubarrays'; Title='Find whether an array contains a pair with a given difference K.'; BF='PairDiffBF'; OP='PairDiffOP'; BFA='Compare every possible pair.'; OPA='Use HashSet to search for the required difference.'; BFT='O(n²)'; OPT='O(n) expected'; BFS='O(1)'; OPS='O(n)'; Logic='K is a non-negative absolute difference. K=0 is true only when the array contains a duplicate; long arithmetic avoids int subtraction overflow.'; ExIn='4`n1 5 3 4`n2'; ExOut='Pair with difference 2: true' },
    @{ N=18; Part='Part4_PairsSubarrays'; Title='Find the maximum sum of any two elements in an array.'; BF='MaxPairSumBF'; OP='MaxPairSumOP'; BFA='Generate all pairs and calculate their sums.'; OPA='Find the largest and second-largest elements in one traversal.'; BFT='O(n²)'; OPT='O(n)'; BFS='O(1)'; OPS='O(1)'; Logic='Two distinct positions are required, but their values may be equal. Long sums and null sentinels allow all-negative arrays.'; ExIn='3`n-8 -3 -5'; ExOut='Maximum pair sum: -8' },
    @{ N=19; Part='Part4_PairsSubarrays'; Title='Find the maximum sum of a contiguous subarray.'; BF='MaxSubarrayBF'; OP='MaxSubarrayOP'; BFA='Generate all subarrays and calculate their sums.'; OPA='Use Kadane''s algorithm.'; BFT='O(n³)'; OPT='O(n)'; BFS='O(1)'; OPS='O(1)'; Logic='The brute-force version recomputes each range sum. Kadane’s version starts from the first value, so all-negative inputs return their largest element.'; ExIn='9`n-2 1 -3 4 -1 2 1 -5 4'; ExOut='Maximum subarray sum: 6' },
    @{ N=20; Part='Part4_PairsSubarrays'; Title='Find the equilibrium index of an array.'; BF='EquilibriumBF'; OP='EquilibriumOP'; BFA='Calculate left and right sums separately for every index.'; OPA='Use total sum and maintain a running left sum.'; BFT='O(n²)'; OPT='O(n)'; BFS='O(1)'; OPS='O(n)'; Logic='An equilibrium index has equal sums strictly to its left and right; the current value is excluded. Return the first 0-based index or none.'; ExIn='5`n1 3 5 2 2'; ExOut='Equilibrium index: 2' },
    @{ N=21; Part='Part5_Strings'; Title='Check whether two strings are anagrams.'; BF='AnagramBF'; OP='AnagramOP'; BFA='Compare character frequencies by repeatedly counting occurrences.'; OPA='Use a character frequency array.'; BFT='O(n²)'; OPT='O(n+m)'; BFS='O(n+m)'; OPS='O(1) fixed table'; Logic='Both remove whitespace and ignore case before comparing UTF-16 characters. Different normalized lengths cannot be anagrams.'; ExIn='Dormitory / Dirty room'; ExOut='Anagrams: true' },
    @{ N=22; Part='Part5_Strings'; Title='Find the first non-repeating character in a string.'; BF='FirstUniqueBF'; OP='FirstUniqueOP'; BFA='For each character, count its occurrences by scanning the string.'; OPA='Use a frequency array and a second traversal.'; BFT='O(n²)'; OPT='O(n)'; BFS='O(1)'; OPS='O(1) fixed table'; Logic='Characters are case-sensitive and spaces are ordinary characters. Return the first character with count one, or none.'; ExIn='swiss'; ExOut='First non-repeating: w' },
    @{ N=23; Part='Part5_Strings'; Title='Count the number of vowels in a string.'; BF='VowelCountBF'; OP='VowelCountOP'; BFA='Compare each character with all vowels individually.'; OPA='Use a single traversal with a direct lookup condition.'; BFT='O(n)'; OPT='O(n)'; BFS='O(n) in this implementation'; OPS='O(1)'; Logic='Counts a, e, i, o, u in either case. Other characters, including accented vowels, are not counted.'; ExIn='Education'; ExOut='Vowel count: 5' },
    @{ N=24; Part='Part5_Strings'; Title='Remove duplicate characters from a string.'; BF='RemoveDupCharsBF'; OP='RemoveDupCharsOP'; BFA='Compare each character with previously processed characters.'; OPA='Use a boolean frequency array or LinkedHashSet.'; BFT='O(n²)'; OPT='O(n)'; BFS='O(n)'; OPS='O(1) fixed table plus output'; Logic='Keeps the first occurrence of every UTF-16 character, preserving original order and case.'; ExIn='programming'; ExOut='Without duplicates: progamin' },
    @{ N=25; Part='Part5_Strings'; Title='Check whether a string is a palindrome.'; BF='StringPalBF'; OP='StringPalOP'; BFA='Reverse the string and compare it with the original.'; OPA='Use two pointers from both ends without creating another string.'; BFT='O(n)'; OPT='O(n)'; BFS='O(n)'; OPS='O(1)'; Logic='Policy: ignore whitespace and case; punctuation remains significant. Both compare using this same normalized policy.'; ExIn='A man a plan a canal Panama'; ExOut='Palindrome: true' },
    @{ N=26; Part='Part6_Mathematics'; Title='Find the GCD of two numbers.'; BF='GcdBF'; OP='GcdOP'; BFA='Check every number up to the smaller input.'; OPA='Use Euclidean algorithm.'; BFT='O(min(|a|,|b|))'; OPT='O(log(min(|a|,|b|)))'; BFS='O(1)'; OPS='O(1)'; Logic='Uses absolute magnitudes; gcd(0,b)=|b| and gcd(0,0)=0. Programs accept signed long inputs except the most-negative long magnitude cannot be represented.'; ExIn='-48 18'; ExOut='GCD: 6' },
    @{ N=27; Part='Part6_Mathematics'; Title='Find the LCM of two numbers.'; BF='LcmBF'; OP='LcmOP'; BFA='Check multiples until a common multiple is found.'; OPA='Use LCM = (a / GCD) × b.'; BFT='O(a × b) in the worst case'; OPT='O(log(min(a,b)))'; BFS='O(1)'; OPS='O(1)'; Logic='Input values are integers; signs are ignored and either zero gives LCM zero. The optimized method divides before multiplying; any pair of int magnitudes has an LCM that fits in long.'; ExIn='12 18'; ExOut='LCM: 36' },
    @{ N=28; Part='Part6_Mathematics'; Title='Check whether a number is a perfect number.'; BF='PerfectNumBF'; OP='PerfectNumOP'; BFA='Check every number from 1 to N-1 as a possible divisor.'; OPA='Check divisors only up to √N and add divisor pairs.'; BFT='O(n)'; OPT='O(√n)'; BFS='O(1)'; OPS='O(1)'; Logic='A perfect number equals the sum of its positive proper divisors. Values less than or equal to one are not perfect.'; ExIn='28'; ExOut='Perfect: true' },
    @{ N=29; Part='Part6_Mathematics'; Title='Find the sum of first N natural numbers.'; BF='NaturalSumBF'; OP='NaturalSumOP'; BFA='Add numbers from 1 to N using a loop.'; OPA='Use N × (N + 1) / 2.'; BFT='O(n)'; OPT='O(1)'; BFS='O(1)'; OPS='O(1)'; Logic='N must be non-negative. The optimized implementation divides the even factor before multiplication and stores the result in long.'; ExIn='10'; ExOut='Sum: 55' },
    @{ N=30; Part='Part6_Mathematics'; Title='Find whether a number is a power of 2.'; BF='PowerTwoBF'; OP='PowerTwoOP'; BFA='Repeatedly divide the number by 2 and check the remainder.'; OPA='Use bitwise AND: `(n & (n - 1)) == 0`, with a positive-number check.'; BFT='O(log n)'; OPT='O(1)'; BFS='O(1)'; OPS='O(1)'; Logic='The brute-force version rejects non-positive values, then divides by two. The optimized expression is true only for positive values with one set bit.'; ExIn='16'; ExOut='Power of two: true' }
)

$readme = New-Object System.Text.StringBuilder
[void]$readme.AppendLine('# DSA30: Brute Force and Optimized Java Programs')
[void]$readme.AppendLine()
[void]$readme.AppendLine('A beginner-friendly collection of 30 independent DSA problems. Every question has one brute-force and one optimized Java program, for 60 executable classes total.')
[void]$readme.AppendLine()
[void]$readme.AppendLine('## Complexity summary')
[void]$readme.AppendLine()
[void]$readme.AppendLine('| # | Question | Brute force | Optimized |')
[void]$readme.AppendLine('|---:|---|---|---|')
foreach ($q in $questions) {
    [void]$readme.AppendLine("| $($q.N) | $($q.Title) | $($q.BFT) time, $($q.BFS) auxiliary | $($q.OPT) time, $($q.OPS) auxiliary |")
}
[void]$readme.AppendLine()
[void]$readme.AppendLine('Complexities are for the core algorithm and exclude reading input unless a note says otherwise. HashSet/HashMap operations are expected constant time. The “n” notation refers to input size (or digit count d for number tasks).')
[void]$readme.AppendLine()
[void]$readme.AppendLine('## Questions, approaches, explanations, examples, and source files')
[void]$readme.AppendLine()
foreach ($q in $questions) {
    [void]$readme.AppendLine("### Q$($q.N). $($q.Title)")
    [void]$readme.AppendLine()
    [void]$readme.AppendLine("- **Brute force:** $($q.BFA) Time: $($q.BFT); auxiliary space: $($q.BFS).")
    [void]$readme.AppendLine("- **Optimized:** $($q.OPA) Time: $($q.OPT); auxiliary space: $($q.OPS).")
    [void]$readme.AppendLine("- **Logic and policy:** $($q.Logic)")
    [void]$readme.AppendLine("- **Example input:** ``$($q.ExIn)``")
    [void]$readme.AppendLine("- **Example output:** ``$($q.ExOut)``")
    [void]$readme.AppendLine("- **Files:** [$($q.BF).java]($($q.Part)/$($q.BF).java), [$($q.OP).java]($($q.Part)/$($q.OP).java)")
    [void]$readme.AppendLine()
}
[void]$readme.AppendLine('## Complexity and implementation notes')
[void]$readme.AppendLine()
[void]$readme.AppendLine('- Q8 optimized arithmetic itself is O(1), as in the supplied table; this standalone program necessarily reads N-1 values, making total runtime including input O(n).')
[void]$readme.AppendLine('- Q14 uses **multiset intersection** (repeated shared values up to the smaller frequency), not a set of unique common values. Its optimized frequency map preserves that convention and runs in expected O(n+m).')
[void]$readme.AppendLine('- Q21 ignores whitespace and case. Q25 ignores whitespace and case but keeps punctuation significant. Q22 and Q24 are case-sensitive.')
[void]$readme.AppendLine('- Q23 brute force compares against five vowels for each character, which is still O(n) because five is constant; it allocates a small vowel list in the loop, unlike the O(1)-space optimized version.')
[void]$readme.AppendLine('- Q26 reads signed long values and reports magnitude-based GCD; `Long.MIN_VALUE` magnitude is outside the positive long range. The optimized implementation follows the standard Euclidean algorithm.')
[void]$readme.AppendLine('- Q27 takes int inputs so the exact LCM fits in long; division is performed before multiplication. The brute-force method is intentionally slow, matching the requested multiples search.')
[void]$readme.AppendLine('- Q18 uses long for pair sums, Q19 uses long for subarray sums, and Q29 uses long for the result.')
[void]$readme.AppendLine()
[void]$readme.AppendLine('## Compile and run one program')
[void]$readme.AppendLine()
[void]$readme.AppendLine('From the `DSA30` directory in PowerShell:')
[void]$readme.AppendLine()
[void]$readme.AppendLine('```powershell')
[void]$readme.AppendLine('javac -d out .\Part1_BasicNumbers\PrimeOP.java')
[void]$readme.AppendLine('java -cp out PrimeOP')
[void]$readme.AppendLine('```')
[void]$readme.AppendLine()
[void]$readme.AppendLine('For all 60 programs, run `.\run_all.ps1`. It compiles each source independently, then runs each class with its own safe test input and checks its expected output. See [RUN_GUIDE.md](RUN_GUIDE.md) for VS Code instructions.')
[void]$readme.AppendLine()
[void]$readme.AppendLine('Test fixtures are in `tests/`: every class has a `.in` input and `.expected` output file. Compiled `.class` files go into `out/`; source files remain unchanged.')
[IO.File]::WriteAllText((Join-Path $root 'README.md'), $readme.ToString(), [Text.Encoding]::UTF8)
Write-Output "Generated $($programs.Count) Java programs, $($programs.Count * 2) test fixtures, README.md, RUN_GUIDE.md, and run_all.ps1 in $root"
