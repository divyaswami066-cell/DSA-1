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
