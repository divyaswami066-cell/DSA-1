import java.util.Scanner;

public class ArmstrongBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        boolean armstrong = n >= 0;
        String digits = Integer.toString(n).replace("-", "");
        int[] values = new int[digits.length()];
        long sum = 0;
        // Keep the digits, then calculate each digit's power with repeated multiplication.
        // Time: O(d^2); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) values[i] = digits.charAt(i) - '0';
        for (int value : values) {
            long power = 1;
            for (int j = 0; j < values.length; j++) power *= value;
            sum += power;
        }
        System.out.println("Armstrong: " + (armstrong && sum == n));
    }
}
