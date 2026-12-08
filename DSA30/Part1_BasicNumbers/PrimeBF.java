import java.util.Scanner;

public class PrimeBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean prime = n >= 2;
        // Brute force: try every possible divisor below n.
        // Time: O(n); auxiliary space: O(1).
        for (long i = 2; prime && i < n; i++) {
            if (n % i == 0) prime = false;
        }
        System.out.println("Prime: " + prime);
    }
}
