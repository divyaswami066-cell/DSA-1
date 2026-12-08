import java.util.Scanner;

public class DigitSumBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        String digits = Long.toString(n).replace("-", "");
        int sum = 0;
        // Convert to text, then add each decimal digit.
        // Time: O(d); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) sum += digits.charAt(i) - '0';
        System.out.println("Digit sum: " + sum);
    }
}
