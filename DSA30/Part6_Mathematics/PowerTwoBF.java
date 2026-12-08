import java.util.Scanner;

public class PowerTwoBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean power = n > 0;
        // Repeatedly divide positive even values by two.
        // Time: O(log n); auxiliary space: O(1).
        while (power && n > 1) {
            if (n % 2 != 0) power = false;
            else n /= 2;
        }
        System.out.println("Power of two: " + power);
    }
}
