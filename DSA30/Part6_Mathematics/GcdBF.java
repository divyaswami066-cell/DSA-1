import java.util.Scanner;

public class GcdBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long first = Math.abs((long) scanner.nextInt());
        long second = Math.abs((long) scanner.nextInt());
        long limit = Math.min(first, second);
        long gcd = limit == 0 ? Math.max(first, second) : 0;
        // Test every positive candidate divisor through the smaller magnitude.
        // Time: O(min(|a|,|b|)); auxiliary space: O(1).
        for (long candidate = 1; candidate <= limit; candidate++)
            if (first % candidate == 0 && second % candidate == 0) gcd = candidate;
        System.out.println("GCD: " + gcd);
    }
}
