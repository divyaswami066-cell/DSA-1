import java.util.Scanner;

public class PrimeOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean prime = n >= 2;
        // A composite number has a factor no larger than its square root.
        // Time: O(sqrt(n)); auxiliary space: O(1).
        for (long i = 2; prime && i <= n / i; i++) {
            if (n % i == 0) prime = false;
        }
        System.out.println("Prime: " + prime);
    }
}
