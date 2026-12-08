import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class FrequencyOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Map<Integer, Integer> counts = new HashMap<>();
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            counts.put(value, counts.getOrDefault(value, 0) + 1);
        }
        int queries = scanner.nextInt();
        // Precompute once, then answer each query with a map lookup.
        // Time: O(n) expected preprocessing and O(1) expected per query; auxiliary space: O(n).
        for (int i = 0; i < queries; i++) {
            int target = scanner.nextInt();
            System.out.println("Frequency of " + target + ": " + counts.getOrDefault(target, 0));
        }
    }
}
