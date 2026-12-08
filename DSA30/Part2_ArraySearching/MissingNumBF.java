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
