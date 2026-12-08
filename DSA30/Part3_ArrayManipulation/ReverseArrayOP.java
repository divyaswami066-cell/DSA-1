import java.util.Arrays;
import java.util.Scanner;

public class ReverseArrayOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        // Swap matching elements from the two ends until the pointers meet.
        // Time: O(n); auxiliary space: O(1).
        for (int left = 0, right = n - 1; left < right; left++, right--) {
            int temp = values[left];
            values[left] = values[right];
            values[right] = temp;
        }
        System.out.println("Array: " + Arrays.toString(values));
    }
}
