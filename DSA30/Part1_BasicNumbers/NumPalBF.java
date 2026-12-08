import java.util.Scanner;

public class NumPalBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean palindrome = n >= 0;
        // Reverse the decimal text so large reversed values cannot overflow.
        // Time: O(d); auxiliary space: O(d).
        String text = Long.toString(n);
        String reversed = new StringBuilder(text).reverse().toString();
        palindrome = palindrome && text.equals(reversed);
        System.out.println("Palindrome: " + palindrome);
    }
}
