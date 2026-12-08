import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class RemoveDuplicatesBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        List<Integer> unique = new ArrayList<>();
        // For each sorted value, search the output built so far before appending.
        // Time: O(n^2); auxiliary space: O(n).
        for (int value : values) {
            boolean found = false;
            for (int kept : unique) if (kept == value) found = true;
            if (!found) unique.add(value);
        }
        System.out.println("Unique sorted values: " + unique);
    }
}
