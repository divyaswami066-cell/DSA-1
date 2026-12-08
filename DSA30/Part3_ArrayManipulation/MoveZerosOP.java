import java.util.Arrays;
import java.util.Scanner;

public class MoveZerosOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int next = 0;
        // Stable write pointer keeps non-zero elements in their original order.
        // Time: O(n); auxiliary space: O(1), modifying the input array.
        for (int value : values) if (value != 0) values[next++] = value;
        while (next < n) values[next++] = 0;
        System.out.println("Array: " + Arrays.toString(values));
    }
}
