# DSA30: Brute Force and Optimized Java Programs

A beginner-friendly collection of 30 independent DSA problems. Every question has one brute-force and one optimized Java program, for 60 executable classes total.

## Complexity summary

| # | Question | Brute force | Optimized |
|---:|---|---|---|
| 1 | Check whether a number is prime. | O(n) time, O(1) auxiliary | O(sqrt(n)) time, O(1) auxiliary |
| 2 | Check whether a number is a palindrome. | O(d) time, O(d) auxiliary | O(d) time, O(1) auxiliary |
| 3 | Find the sum of digits of a number. | O(d) time, O(d) auxiliary | O(d) time, O(1) auxiliary |
| 4 | Find the largest digit in a number. | O(d) time, O(d) auxiliary | O(d) time, O(1) auxiliary |
| 5 | Check whether a number is an Armstrong number. | O(d^2) time, O(d) auxiliary | O(d) time, O(1) auxiliary |
| 6 | Find whether an array contains duplicate elements. | O(n^2) time, O(1) auxiliary | O(n) expected time, O(n) auxiliary |
| 7 | Find the second-largest distinct element in an array. | O(n log n) time, O(1) algorithmic auxiliary | O(n) time, O(1) auxiliary |
| 8 | Find the missing number from 1 to N. | O(n^2) time, O(1) auxiliary | O(1) arithmetic time, O(1) auxiliary |
| 9 | Find the first repeating element in an array. | O(n^2) time, O(1) auxiliary | O(n) expected time, O(n) auxiliary |
| 10 | Find the frequency of a given element in an array. | O(n) per query time, O(n) including input auxiliary | O(n) preprocessing, O(1) expected per query time, O(n) auxiliary |
| 11 | Move all zeros to the end of an array. | O(n) time, O(n) auxiliary | O(n) time, O(1) auxiliary |
| 12 | Reverse an array. | O(n) time, O(n) auxiliary | O(n) time, O(1) auxiliary |
| 13 | Remove duplicate elements from a sorted array. | O(n^2) time, O(n) auxiliary | O(n) time, O(1) auxiliary |
| 14 | Find the intersection of two arrays. | O(n x m) time, O(m+r) auxiliary | O(n + m) expected time, O(m+r) auxiliary |
| 15 | Merge two sorted arrays. | O((n + m) log(n + m)) time, O(n+m) auxiliary | O(n + m) time, O(n+m) auxiliary |
| 16 | Find two elements whose sum equals a target. | O(n^2) time, O(1) auxiliary | O(n) expected time, O(n) auxiliary |
| 17 | Find whether an array contains a pair with a given difference K. | O(n^2) time, O(1) auxiliary | O(n) expected time, O(n) auxiliary |
| 18 | Find the maximum sum of any two elements in an array. | O(n^2) time, O(1) auxiliary | O(n) time, O(1) auxiliary |
| 19 | Find the maximum sum of a contiguous subarray. | O(n^3) time, O(1) auxiliary | O(n) time, O(1) auxiliary |
| 20 | Find the equilibrium index of an array. | O(n^2) time, O(1) auxiliary | O(n) time, O(n) auxiliary |
| 21 | Check whether two strings are anagrams. | O(n^2) time, O(n+m) auxiliary | O(n+m) time, O(1) fixed table auxiliary |
| 22 | Find the first non-repeating character in a string. | O(n^2) time, O(1) auxiliary | O(n) time, O(1) fixed table auxiliary |
| 23 | Count the number of vowels in a string. | O(n) time, O(n) in this implementation auxiliary | O(n) time, O(1) auxiliary |
| 24 | Remove duplicate characters from a string. | O(n^2) time, O(n) auxiliary | O(n) time, O(1) fixed table plus output auxiliary |
| 25 | Check whether a string is a palindrome. | O(n) time, O(n) auxiliary | O(n) time, O(1) auxiliary |
| 26 | Find the GCD of two numbers. | O(min(|a|,|b|)) time, O(1) auxiliary | O(log(min(|a|,|b|))) time, O(1) auxiliary |
| 27 | Find the LCM of two numbers. | O(a x b) in the worst case time, O(1) auxiliary | O(log(min(a,b))) time, O(1) auxiliary |
| 28 | Check whether a number is a perfect number. | O(n) time, O(1) auxiliary | O(sqrt(n)) time, O(1) auxiliary |
| 29 | Find the sum of first N natural numbers. | O(n) time, O(1) auxiliary | O(1) time, O(1) auxiliary |
| 30 | Find whether a number is a power of 2. | O(log n) time, O(1) auxiliary | O(1) time, O(1) auxiliary |

Complexities are for the core algorithm and exclude reading input unless a note says otherwise. HashSet/HashMap operations are expected constant time. The "n" notation refers to input size (or digit count d for number tasks).

## Questions, approaches, explanations, examples, and source files

### Q1. Check whether a number is prime.

- **Brute force:** Check divisibility from 2 to N-1. Time: O(n); auxiliary space: O(1).
- **Optimized:** Check divisibility only up to sqrt(N). Time: O(sqrt(n)); auxiliary space: O(1).
- **Logic and policy:** Try every divisor in the brute-force file. The optimized file stops once i exceeds n/i, which is an overflow-safe square-root boundary.
- **Example input:** `1`
- **Example output:** `Prime: false`
- **Files:** [PrimeBF.java](Part1_BasicNumbers/PrimeBF.java), [PrimeOP.java](Part1_BasicNumbers/PrimeOP.java)

### Q2. Check whether a number is a palindrome.

- **Brute force:** Reverse the number and compare. Time: O(d); auxiliary space: O(d).
- **Optimized:** Compare first and last digits by removing them iteratively. Time: O(d); auxiliary space: O(1).
- **Logic and policy:** Negative numbers are not palindromes; zero is. The brute-force version reverses decimal text to avoid overflow. The optimized version strips outer digits.
- **Example input:** `0`
- **Example output:** `Palindrome: true`
- **Files:** [NumPalBF.java](Part1_BasicNumbers/NumPalBF.java), [NumPalOP.java](Part1_BasicNumbers/NumPalOP.java)

### Q3. Find the sum of digits of a number.

- **Brute force:** Convert number into a string and iterate through characters. Time: O(d); auxiliary space: O(d).
- **Optimized:** Extract digits using `% 10` and `/ 10`. Time: O(d); auxiliary space: O(1).
- **Logic and policy:** Both treat the sign as not part of the digit sum. The optimized remainder operation also handles the minimum long value safely.
- **Example input:** `-1203`
- **Example output:** `Digit sum: 6`
- **Files:** [DigitSumBF.java](Part1_BasicNumbers/DigitSumBF.java), [DigitSumOP.java](Part1_BasicNumbers/DigitSumOP.java)

### Q4. Find the largest digit in a number.

- **Brute force:** Store all digits in an array and find the maximum. Time: O(d); auxiliary space: O(d).
- **Optimized:** Find the maximum while extracting digits. Time: O(d); auxiliary space: O(1).
- **Logic and policy:** Both inspect the absolute decimal digits; zero has largest digit zero.
- **Example input:** `-9070`
- **Example output:** `Largest digit: 9`
- **Files:** [LargestDigitBF.java](Part1_BasicNumbers/LargestDigitBF.java), [LargestDigitOP.java](Part1_BasicNumbers/LargestDigitOP.java)

### Q5. Check whether a number is an Armstrong number.

- **Brute force:** Extract digits and calculate powers using a separate digit array. Time: O(d^2); auxiliary space: O(d).
- **Optimized:** Calculate digit powers while extracting digits without storing them. Time: O(d); auxiliary space: O(1).
- **Logic and policy:** Raise each digit to the total number of digits and compare the sum to the original non-negative integer. Examples with one and multiple digits are handled.
- **Example input:** `153`
- **Example output:** `Armstrong: true`
- **Files:** [ArmstrongBF.java](Part1_BasicNumbers/ArmstrongBF.java), [ArmstrongOP.java](Part1_BasicNumbers/ArmstrongOP.java)

### Q6. Find whether an array contains duplicate elements.

- **Brute force:** Compare every pair using nested loops. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use HashSet to track visited elements. Time: O(n) expected; auxiliary space: O(n).
- **Logic and policy:** Compare all pairs or stop remembering new values in a set. Negative and repeated integers are treated like all other values.
- **Example input:** `4 / 4 -1 2 -1`
- **Example output:** `Contains duplicate: true`
- **Files:** [DuplicateBF.java](Part2_ArraySearching/DuplicateBF.java), [DuplicateOP.java](Part2_ArraySearching/DuplicateOP.java)

### Q7. Find the second-largest distinct element in an array.

- **Brute force:** Sort the array and find the second-largest distinct value. Time: O(n log n); auxiliary space: O(1) algorithmic.
- **Optimized:** Find the largest and second-largest in one traversal. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Duplicates of the maximum are skipped. If fewer than two distinct values exist, print not found.
- **Example input:** `4 / 5 1 5 3`
- **Example output:** `Second-largest distinct: 3`
- **Files:** [SecondLargestBF.java](Part2_ArraySearching/SecondLargestBF.java), [SecondLargestOP.java](Part2_ArraySearching/SecondLargestOP.java)

### Q8. Find the missing number from 1 to N.

- **Brute force:** Check each number from 1 to N against the array. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use the mathematical sum formula. Time: O(1) arithmetic; auxiliary space: O(1).
- **Logic and policy:** Input is N followed by N-1 distinct array values from 1 through N, with exactly one missing. Optimized program uses a long sum.
- **Example input:** `5 / 1 2 4 5`
- **Example output:** `Missing number: 3`
- **Files:** [MissingNumBF.java](Part2_ArraySearching/MissingNumBF.java), [MissingNumOP.java](Part2_ArraySearching/MissingNumOP.java)

### Q9. Find the first repeating element in an array.

- **Brute force:** Compare each element with the remaining elements. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use HashMap to track frequencies and find the first repeating element. Time: O(n) expected; auxiliary space: O(n).
- **Logic and policy:** "First" means the repeated value whose first occurrence is earliest in the original array. If no value repeats, print none.
- **Example input:** `7 / 10 5 3 4 3 5 6`
- **Example output:** `First repeating: 5`
- **Files:** [FirstRepeatBF.java](Part2_ArraySearching/FirstRepeatBF.java), [FirstRepeatOP.java](Part2_ArraySearching/FirstRepeatOP.java)

### Q10. Find the frequency of a given element in an array.

- **Brute force:** Count occurrences using a loop. Time: O(n) per query; auxiliary space: O(n) including input.
- **Optimized:** Use a frequency map when multiple frequency queries are required. Time: O(n) preprocessing, O(1) expected per query; auxiliary space: O(n).
- **Logic and policy:** Brute force input is n, n values, one target. Optimized input is n, n values, query count, then all query values; the map is built once.
- **Example input:** `5 / 1 2 2 3 2 / 3 / 2 4 1`
- **Example output:** `Frequency of 2: 3; Frequency of 4: 0; Frequency of 1: 1`
- **Files:** [FrequencyBF.java](Part2_ArraySearching/FrequencyBF.java), [FrequencyOP.java](Part2_ArraySearching/FrequencyOP.java)

### Q11. Move all zeros to the end of an array.

- **Brute force:** Create a new array and copy non-zero elements followed by zeros. Time: O(n); auxiliary space: O(n).
- **Optimized:** Use the two-pointer technique in-place. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Both preserve the relative order of non-zero values. The optimized version writes non-zeros forward and fills the remainder with zeros.
- **Example input:** `5 / 0 1 0 3 12`
- **Example output:** `Array: [1, 3, 12, 0, 0]`
- **Files:** [MoveZerosBF.java](Part3_ArrayManipulation/MoveZerosBF.java), [MoveZerosOP.java](Part3_ArrayManipulation/MoveZerosOP.java)

### Q12. Reverse an array.

- **Brute force:** Create another array and copy elements in reverse order. Time: O(n); auxiliary space: O(n).
- **Optimized:** Use two pointers and swap elements in-place. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** The brute-force version writes elements into mirrored indices in a new array. The optimized version swaps the ends moving inward.
- **Example input:** `5 / 1 2 3 4 5`
- **Example output:** `Array: [5, 4, 3, 2, 1]`
- **Files:** [ReverseArrayBF.java](Part3_ArrayManipulation/ReverseArrayBF.java), [ReverseArrayOP.java](Part3_ArrayManipulation/ReverseArrayOP.java)

### Q13. Remove duplicate elements from a sorted array.

- **Brute force:** Use another array and check whether each element is already present. Time: O(n^2); auxiliary space: O(n).
- **Optimized:** Use the two-pointer technique. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Input must be sorted. Both keep one copy of every value and preserve the sorted order.
- **Example input:** `5 / 1 1 2 2 3`
- **Example output:** `Unique sorted values: [1, 2, 3]`
- **Files:** [RemoveDuplicatesBF.java](Part3_ArrayManipulation/RemoveDuplicatesBF.java), [RemoveDuplicatesOP.java](Part3_ArrayManipulation/RemoveDuplicatesOP.java)

### Q14. Find the intersection of two arrays.

- **Brute force:** Compare every element of the first array with every element of the second array. Time: O(n x m); auxiliary space: O(m+r).
- **Optimized:** Use HashSet to find common elements. Time: O(n + m) expected; auxiliary space: O(m+r).
- **Logic and policy:** Convention: output unique common values, ordered by first occurrence in the first array. The optimized version uses a HashSet to test membership and a second set to suppress repeated output values.
- **Example input:** `5 / 1 2 2 3 4 / 4 / 2 2 4 4`
- **Example output:** `Intersection (unique): [2, 4]`
- **Files:** [IntersectionBF.java](Part3_ArrayManipulation/IntersectionBF.java), [IntersectionOP.java](Part3_ArrayManipulation/IntersectionOP.java)

### Q15. Merge two sorted arrays.

- **Brute force:** Merge into a new array and sort the result. Time: O((n + m) log(n + m)); auxiliary space: O(n+m).
- **Optimized:** Use two pointers to merge in sorted order. Time: O(n + m); auxiliary space: O(n+m).
- **Logic and policy:** Both inputs are expected to be sorted ascending. The optimized version takes the smaller current value from the two arrays.
- **Example input:** `3 / 1 4 7 / 3 / 2 3 8`
- **Example output:** `Merged: [1, 2, 3, 4, 7, 8]`
- **Files:** [MergeSortedBF.java](Part3_ArrayManipulation/MergeSortedBF.java), [MergeSortedOP.java](Part3_ArrayManipulation/MergeSortedOP.java)

### Q16. Find two elements whose sum equals a target.

- **Brute force:** Check every possible pair. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use HashSet to find the complement. Time: O(n) expected; auxiliary space: O(n).
- **Logic and policy:** Only distinct array positions may form a pair. Prints the first discovered pair or no solution.
- **Example input:** `4 / 2 7 11 15 / 9`
- **Example output:** `Pair: 2, 7`
- **Files:** [PairSumBF.java](Part4_PairsSubarrays/PairSumBF.java), [PairSumOP.java](Part4_PairsSubarrays/PairSumOP.java)

### Q17. Find whether an array contains a pair with a given difference K.

- **Brute force:** Compare every possible pair. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use HashSet to search for the required difference. Time: O(n) expected; auxiliary space: O(n).
- **Logic and policy:** K is a non-negative absolute difference. K=0 is true only when the array contains a duplicate; long arithmetic avoids int subtraction overflow.
- **Example input:** `4 / 1 5 3 4 / 2`
- **Example output:** `Pair with difference 2: true`
- **Files:** [PairDiffBF.java](Part4_PairsSubarrays/PairDiffBF.java), [PairDiffOP.java](Part4_PairsSubarrays/PairDiffOP.java)

### Q18. Find the maximum sum of any two elements in an array.

- **Brute force:** Generate all pairs and calculate their sums. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Find the largest and second-largest elements in one traversal. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Two distinct positions are required, but their values may be equal. Long sums and null sentinels allow all-negative arrays.
- **Example input:** `3 / -8 -3 -5`
- **Example output:** `Maximum pair sum: -8`
- **Files:** [MaxPairSumBF.java](Part4_PairsSubarrays/MaxPairSumBF.java), [MaxPairSumOP.java](Part4_PairsSubarrays/MaxPairSumOP.java)

### Q19. Find the maximum sum of a contiguous subarray.

- **Brute force:** Generate all subarrays and calculate their sums. Time: O(n^3); auxiliary space: O(1).
- **Optimized:** Use Kadane's algorithm. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** The brute-force version recomputes each range sum. Kadane's version starts from the first value, so all-negative inputs return their largest element.
- **Example input:** `9 / -2 1 -3 4 -1 2 1 -5 4`
- **Example output:** `Maximum subarray sum: 6`
- **Files:** [MaxSubarrayBF.java](Part4_PairsSubarrays/MaxSubarrayBF.java), [MaxSubarrayOP.java](Part4_PairsSubarrays/MaxSubarrayOP.java)

### Q20. Find the equilibrium index of an array.

- **Brute force:** Calculate left and right sums separately for every index. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use total sum and maintain a running left sum. Time: O(n); auxiliary space: O(n).
- **Logic and policy:** An equilibrium index has equal sums strictly to its left and right; the current value is excluded. Return the first 0-based index or none.
- **Example input:** `5 / 1 3 5 2 2`
- **Example output:** `Equilibrium index: 2`
- **Files:** [EquilibriumBF.java](Part4_PairsSubarrays/EquilibriumBF.java), [EquilibriumOP.java](Part4_PairsSubarrays/EquilibriumOP.java)

### Q21. Check whether two strings are anagrams.

- **Brute force:** Compare character frequencies by repeatedly counting occurrences. Time: O(n^2); auxiliary space: O(n+m).
- **Optimized:** Use a character frequency array. Time: O(n+m); auxiliary space: O(1) fixed table.
- **Logic and policy:** Both remove whitespace and ignore case before comparing UTF-16 characters. Different normalized lengths cannot be anagrams.
- **Example input:** `Dormitory / Dirty room`
- **Example output:** `Anagrams: true`
- **Files:** [AnagramBF.java](Part5_Strings/AnagramBF.java), [AnagramOP.java](Part5_Strings/AnagramOP.java)

### Q22. Find the first non-repeating character in a string.

- **Brute force:** For each character, count its occurrences by scanning the string. Time: O(n^2); auxiliary space: O(1).
- **Optimized:** Use a frequency array and a second traversal. Time: O(n); auxiliary space: O(1) fixed table.
- **Logic and policy:** Characters are case-sensitive and spaces are ordinary characters. Return the first character with count one, or none.
- **Example input:** `swiss`
- **Example output:** `First non-repeating: w`
- **Files:** [FirstUniqueBF.java](Part5_Strings/FirstUniqueBF.java), [FirstUniqueOP.java](Part5_Strings/FirstUniqueOP.java)

### Q23. Count the number of vowels in a string.

- **Brute force:** Compare each character with all vowels individually. Time: O(n); auxiliary space: O(n) in this implementation.
- **Optimized:** Use a single traversal with a direct lookup condition. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Counts a, e, i, o, u in either case. Other characters, including accented vowels, are not counted.
- **Example input:** `Education`
- **Example output:** `Vowel count: 5`
- **Files:** [VowelCountBF.java](Part5_Strings/VowelCountBF.java), [VowelCountOP.java](Part5_Strings/VowelCountOP.java)

### Q24. Remove duplicate characters from a string.

- **Brute force:** Compare each character with previously processed characters. Time: O(n^2); auxiliary space: O(n).
- **Optimized:** Use a boolean frequency array or LinkedHashSet. Time: O(n); auxiliary space: O(1) fixed table plus output.
- **Logic and policy:** Keeps the first occurrence of every UTF-16 character, preserving original order and case.
- **Example input:** `programming`
- **Example output:** `Without duplicates: progamin`
- **Files:** [RemoveDupCharsBF.java](Part5_Strings/RemoveDupCharsBF.java), [RemoveDupCharsOP.java](Part5_Strings/RemoveDupCharsOP.java)

### Q25. Check whether a string is a palindrome.

- **Brute force:** Reverse the string and compare it with the original. Time: O(n); auxiliary space: O(n).
- **Optimized:** Use two pointers from both ends without creating another string. Time: O(n); auxiliary space: O(1).
- **Logic and policy:** Policy: ignore whitespace and case; punctuation remains significant. Both compare using this same normalized policy.
- **Example input:** `A man a plan a canal Panama`
- **Example output:** `Palindrome: true`
- **Files:** [StringPalBF.java](Part5_Strings/StringPalBF.java), [StringPalOP.java](Part5_Strings/StringPalOP.java)

### Q26. Find the GCD of two numbers.

- **Brute force:** Check every number up to the smaller input. Time: O(min(|a|,|b|)); auxiliary space: O(1).
- **Optimized:** Use Euclidean algorithm. Time: O(log(min(|a|,|b|))); auxiliary space: O(1).
- **Logic and policy:** Uses absolute magnitudes; gcd(0,b)=|b| and gcd(0,0)=0. Programs accept signed long inputs except the most-negative long magnitude cannot be represented.
- **Example input:** `-48 18`
- **Example output:** `GCD: 6`
- **Files:** [GcdBF.java](Part6_Mathematics/GcdBF.java), [GcdOP.java](Part6_Mathematics/GcdOP.java)

### Q27. Find the LCM of two numbers.

- **Brute force:** Check multiples until a common multiple is found. Time: O(a x b) in the worst case; auxiliary space: O(1).
- **Optimized:** Use LCM = (a / GCD) x b. Time: O(log(min(a,b))); auxiliary space: O(1).
- **Logic and policy:** Input values are integers; signs are ignored and either zero gives LCM zero. The optimized method divides before multiplying; any pair of int magnitudes has an LCM that fits in long.
- **Example input:** `12 18`
- **Example output:** `LCM: 36`
- **Files:** [LcmBF.java](Part6_Mathematics/LcmBF.java), [LcmOP.java](Part6_Mathematics/LcmOP.java)

### Q28. Check whether a number is a perfect number.

- **Brute force:** Check every number from 1 to N-1 as a possible divisor. Time: O(n); auxiliary space: O(1).
- **Optimized:** Check divisors only up to sqrt(N) and add divisor pairs. Time: O(sqrt(n)); auxiliary space: O(1).
- **Logic and policy:** A perfect number equals the sum of its positive proper divisors. Values less than or equal to one are not perfect.
- **Example input:** `28`
- **Example output:** `Perfect: true`
- **Files:** [PerfectNumBF.java](Part6_Mathematics/PerfectNumBF.java), [PerfectNumOP.java](Part6_Mathematics/PerfectNumOP.java)

### Q29. Find the sum of first N natural numbers.

- **Brute force:** Add numbers from 1 to N using a loop. Time: O(n); auxiliary space: O(1).
- **Optimized:** Use N x (N + 1) / 2. Time: O(1); auxiliary space: O(1).
- **Logic and policy:** N must be non-negative. The optimized implementation divides the even factor before multiplication and stores the result in long.
- **Example input:** `10`
- **Example output:** `Sum: 55`
- **Files:** [NaturalSumBF.java](Part6_Mathematics/NaturalSumBF.java), [NaturalSumOP.java](Part6_Mathematics/NaturalSumOP.java)

### Q30. Find whether a number is a power of 2.

- **Brute force:** Repeatedly divide the number by 2 and check the remainder. Time: O(log n); auxiliary space: O(1).
- **Optimized:** Use bitwise AND: `(n & (n - 1)) == 0`, with a positive-number check. Time: O(1); auxiliary space: O(1).
- **Logic and policy:** The brute-force version rejects non-positive values, then divides by two. The optimized expression is true only for positive values with one set bit.
- **Example input:** `16`
- **Example output:** `Power of two: true`
- **Files:** [PowerTwoBF.java](Part6_Mathematics/PowerTwoBF.java), [PowerTwoOP.java](Part6_Mathematics/PowerTwoOP.java)

## Complexity and implementation notes

- Q8 optimized arithmetic itself is O(1), as in the supplied table; this standalone program necessarily reads N-1 values, making total runtime including input O(n).
- Q14 uses **unique common values**, ordered by their first appearance in the first input array; repeated common values appear only once.
- Q21 ignores whitespace and case. Q25 ignores whitespace and case but keeps punctuation significant. Q22 and Q24 are case-sensitive.
- Q23 brute force compares against five vowels for each character, which is still O(n) because five is constant; it allocates a small vowel list in the loop, unlike the O(1)-space optimized version.
- Q26 reads signed 32-bit integers and converts to long before taking absolute values, so Integer.MIN_VALUE is safe; gcd(0,b)=|b| and gcd(0,0)=0.
- Q27 takes int inputs so the exact LCM fits in long; division is performed before multiplication. The brute-force method is intentionally slow, matching the requested multiples search.
- Q18 uses long for pair sums, Q19 uses long for subarray sums, and Q29 uses long for the result.

## Compile and run one program

From the `DSA30` directory in PowerShell:

```powershell
javac -d out .\Part1_BasicNumbers\PrimeOP.java
java -cp out PrimeOP
```

For all 60 programs, run `.\run_all.ps1`. It compiles each source independently, then runs each class with its own safe test input and checks its expected output. See [RUN_GUIDE.md](RUN_GUIDE.md) for VS Code instructions.

Test fixtures are in `tests/`: every class has a `.in` input and `.expected` output file. `run_all.ps1` compiles into `out/`; a separate full compile also places each `.class` beside its `.java` file in the corresponding part folder.
