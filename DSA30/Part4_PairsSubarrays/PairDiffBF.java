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
