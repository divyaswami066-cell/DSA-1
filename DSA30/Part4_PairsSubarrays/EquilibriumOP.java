import java.util.Scanner;

public class EquilibriumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        long total = 0;
        for (int i = 0; i < n; i++) { values[i] = scanner.nextInt(); total += values[i]; }
        long left = 0;
        int answer = -1;
        // Subtract the current value from the right total as we advance.
        // Time: O(n); auxiliary space: O(n), excluding the stored input required for a second pass.
        for (int i = 0; i < n; i++) {
            total -= values[i];
            if (left == total) { answer = i; break; }
            left += values[i];
        }
        System.out.println("Equilibrium index: " + (answer < 0 ? "none" : answer));
    }
}
