import java.util.Arrays;
import java.util.Scanner;

public class SecondLargestBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Arrays.sort(values);
        Integer answer = null;
        // Scan the sorted array from the end, skipping repeated maximum values.
        // Time: O(n log n); auxiliary space: O(1) algorithmically (sort implementation may use space).
        for (int i = n - 2; i >= 0; i--) {
            if (values[i] != values[n - 1]) { answer = values[i]; break; }
        }
        System.out.println("Second-largest distinct: " + (answer == null ? "not found" : answer));
    }
}
