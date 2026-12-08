import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class FirstRepeatOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        Map<Integer, Integer> counts = new HashMap<>();
        for (int i = 0; i < n; i++) {
            values[i] = scanner.nextInt();
            counts.put(values[i], counts.getOrDefault(values[i], 0) + 1);
        }
        Integer answer = null;
        // Frequencies locate repeats; the second pass preserves original first-occurrence order.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int value : values) if (counts.get(value) > 1) { answer = value; break; }
        System.out.println("First repeating: " + (answer == null ? "none" : answer));
    }
}
