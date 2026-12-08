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
            long higher = (long) value + k;
            long lower = (long) value - k;
            if (k == 0 ? seen.contains(value)
                    : (higher >= Integer.MIN_VALUE && higher <= Integer.MAX_VALUE && seen.contains((int) higher))
                    || (lower >= Integer.MIN_VALUE && lower <= Integer.MAX_VALUE && seen.contains((int) lower))) {
                found = true;
            }
            seen.add(value);
        }
        System.out.println("Pair with difference " + k + ": " + found);
    }
}
