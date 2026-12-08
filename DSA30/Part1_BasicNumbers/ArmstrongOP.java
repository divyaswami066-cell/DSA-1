import java.util.Scanner;

public class ArmstrongOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        boolean armstrong = n >= 0;
        String text = Integer.toString(n);
        int digits = text.length();
        if (n < 0) digits--;
        int remaining = n;
        long sum = 0;
        // Extract each digit and add its digit-count power without storing a digit array.
        // Time: O(d); auxiliary space: O(1).
        while (remaining > 0) {
            int digit = remaining % 10;
            sum += (long) Math.pow(digit, digits);
            remaining /= 10;
        }
        System.out.println("Armstrong: " + (armstrong && sum == n));
    }
}
