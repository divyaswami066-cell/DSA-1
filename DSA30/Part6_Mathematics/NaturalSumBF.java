import java.util.Scanner;

public class NaturalSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        if (n < 0) {
            System.out.println("Sum: invalid N");
            return;
        }
        long sum = 0;
        // Add each natural number from 1 through N.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 1; i <= n; i++) sum += i;
        System.out.println("Sum: " + sum);
    }
}
