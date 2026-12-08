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
