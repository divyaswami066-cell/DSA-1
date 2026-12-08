import java.util.Arrays;
import java.util.Scanner;

public class ReverseArrayBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int[] reversed = new int[n];
        // Copy each input value into the mirrored position of a new array.
        // Time: O(n); auxiliary space: O(n).
        for (int i = 0; i < n; i++) reversed[n - 1 - i] = values[i];
        System.out.println("Array: " + Arrays.toString(reversed));
    }
}
