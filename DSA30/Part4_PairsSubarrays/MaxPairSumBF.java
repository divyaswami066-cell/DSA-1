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
