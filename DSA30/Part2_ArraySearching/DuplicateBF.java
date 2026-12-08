import java.util.Scanner;

public class DuplicateBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        boolean duplicate = false;
        // Compare every distinct pair; values may be positive, negative, or repeated.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++)
                if (values[i] == values[j]) duplicate = true;
        System.out.println("Contains duplicate: " + duplicate);
    }
}
