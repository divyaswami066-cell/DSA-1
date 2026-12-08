import java.util.Scanner;

public class PowerTwoOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        // A positive power of two has exactly one set bit.
        // Time: O(1); auxiliary space: O(1).
        boolean power = n > 0 && (n & (n - 1)) == 0;
        System.out.println("Power of two: " + power);
    }
}
