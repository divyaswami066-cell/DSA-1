# DSA Tasks

Five independent Java console programs demonstrating binary search, hash-based lookup, and in-place array algorithms. Open the `DSA_Tasks` folder itself in VS Code so its Java project settings and launch configurations are active.

## Running a task in VS Code

1. Install the **Extension Pack for Java** if it is not already installed.
2. Open `DSA_Tasks` as the VS Code workspace folder.
3. Open a file under `src` and select **Run** above its `main` method, or choose **Run Task1** through **Run Task5** in the Run and Debug panel.
4. Enter the requested values in the terminal.

Java sources are in `src`; `.vscode/settings.json` configures the Java project output directory as `bin`. No external Java libraries are used.

## Task 1 — Hospital Patient ID Verification

Insertion-sorts the entered IDs, verifies that they are unique, then performs a manual binary search. The reported index is zero-based in the sorted array.

Sample input:

```text
5
42
10
35
20
50
35
```

Expected output (prompts omitted):

```text
Patient ID 35 exists at index 2 in the sorted array.
```

The binary search takes **O(log N)** time and **O(1)** auxiliary space. The full program takes **O(N^2)** time in the worst case because of insertion sort; sorting itself uses **O(1)** auxiliary space.

## Task 2 — E-Commerce Duplicate Order Detection

Tracks IDs already seen in one `HashSet` and records each repeated ID once in another `HashSet`.

Sample input:

```text
7
501
502
501
503
502
502
504
```

Expected output (prompts omitted; duplicate order is unspecified):

```text
Duplicate order IDs: [501, 502]
```

Average time: **O(N)**. Auxiliary space: **O(N)**.

## Task 3 — Bank Transaction Target Finder

Scans amounts from left to right. A `HashMap` stores previously visited amounts and their earliest indices; safe `long` arithmetic checks whether a complement fits in an `int`.

Sample input:

```text
5
100
250
75
125
300
375
```

Expected output (prompts omitted):

```text
Matching transactions: 250 at index 1 and 125 at index 3
```

Average time: **O(N)**. Auxiliary space: **O(N)**.

## Task 4 — Warehouse Stock Rearrangement

Compacts non-zero quantities in their original order, then fills the remaining positions with zero. The same array is modified in place.

Sample input:

```text
1
```

Expected output:

```text
Before rearrangement: [0, 25, 0, 40, 15, 0, 30]
After rearrangement:  [25, 40, 15, 30, 0, 0, 0]
```

Choose `2` instead to enter a custom array. Time: **O(N)**. Auxiliary space: **O(1)**.

## Task 5 — Employee Performance Ranking

Tracks the highest and second-highest distinct scores in one pass. Equal maximum values do not count as a second distinct score.

Sample input:

```text
7
85
92
75
92
88
85
70
```

Expected output (prompts omitted):

```text
Second Highest Score: 88
```

Time: **O(N)**. Auxiliary space: **O(1)**.
