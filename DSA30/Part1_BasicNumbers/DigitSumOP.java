import java.util.Scanner;

public class DigitSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        long sum = 0;
        // Remainders are between -9 and 9, so this also safely handles Long.MIN_VALUE.
        // Time: O(d); auxiliary space: O(1).
        while (n != 0) {
            sum += Math.abs(n % 10);
            n /= 10;
        }
        System.out.println("Digit sum: " + sum);
    }
}
