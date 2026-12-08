import java.util.Scanner;

public class LargestDigitOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        long remaining = n;
        int largest = 0;
        // Track the maximum as each digit is extracted.
        // Time: O(d); auxiliary space: O(1).
        while (remaining != 0) {
            int digit = (int) Math.abs(remaining % 10);
            if (digit > largest) largest = digit;
            remaining /= 10;
        }
        System.out.println("Largest digit: " + largest);
    }
}
