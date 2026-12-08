import java.util.Scanner;

public class EquilibriumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int answer = -1;
        // Recalculate the sums on each side of each candidate index.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n; i++) {
            long left = 0, right = 0;
            for (int j = 0; j < i; j++) left += values[j];
            for (int j = i + 1; j < n; j++) right += values[j];
            if (left == right) { answer = i; break; }
        }
        System.out.println("Equilibrium index: " + (answer < 0 ? "none" : answer));
    }
}
