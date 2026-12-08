import java.util.Scanner;

public class FirstRepeatBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        Integer answer = null;
        // Select the earliest original position that has a matching later value.
        // Time: O(n^2); auxiliary space: O(1), excluding the input array.
        for (int i = 0; i < n && answer == null; i++)
            for (int j = i + 1; j < n; j++)
                if (values[i] == values[j]) { answer = values[i]; break; }
        System.out.println("First repeating: " + (answer == null ? "none" : answer));
    }
}
