import java.util.Arrays;
import java.util.Scanner;

public class MoveZerosBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int[] result = new int[n];
        int next = 0;
        // Copy non-zero elements in order; the new array is zero-filled.
        // Time: O(n); auxiliary space: O(n).
        for (int value : values) if (value != 0) result[next++] = value;
        System.out.println("Array: " + Arrays.toString(result));
    }
}
