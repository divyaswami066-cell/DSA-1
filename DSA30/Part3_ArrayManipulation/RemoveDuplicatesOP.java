import java.util.Arrays;
import java.util.Scanner;

public class RemoveDuplicatesOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int uniqueCount = 0;
        // Sorted input places equal values together; write one copy of each value in-place.
        // Time: O(n); auxiliary space: O(1).
        for (int value : values) {
            if (uniqueCount == 0 || values[uniqueCount - 1] != value) values[uniqueCount++] = value;
        }
        System.out.println("Unique sorted values: " + Arrays.toString(Arrays.copyOf(values, uniqueCount)));
    }
}
