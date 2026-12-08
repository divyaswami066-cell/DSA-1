import java.util.Scanner;

public class PerfectNumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long sum = 0;
        // A perfect number must exceed 1; add every proper divisor.
        // Time: O(n); auxiliary space: O(1).
        if (n > 1) for (int i = 1; i < n; i++) if (n % i == 0) sum += i;
        System.out.println("Perfect: " + (n > 1 && sum == n));
    }
}
