import java.util.Scanner;

public class LargestDigitBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        String digits = Long.toString(n).replace("-", "");
        int[] values = new int[digits.length()];
        int largest = 0;
        // Store every digit before searching the array for the maximum.
        // Time: O(d); auxiliary space: O(d).
        for (int i = 0; i < digits.length(); i++) values[i] = digits.charAt(i) - '0';
        for (int value : values) if (value > largest) largest = value;
        System.out.println("Largest digit: " + largest);
    }
}
