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
