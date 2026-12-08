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
