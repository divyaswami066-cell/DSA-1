import java.util.Scanner;

public class PerfectNumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long sum = 1;
        // Divisors occur in pairs; check one member of each pair up to sqrt(n).
        // Time: O(sqrt(n)); auxiliary space: O(1).
        if (n <= 1) sum = 0;
        else for (int i = 2; i <= n / i; i++) {
            if (n % i == 0) {
                sum += i;
                if (i != n / i) sum += n / i;
            }
        }
        System.out.println("Perfect: " + (n > 1 && sum == n));
    }
}
