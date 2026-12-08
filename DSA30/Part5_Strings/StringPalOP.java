import java.util.Scanner;

public class StringPalOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int left = 0, right = text.length() - 1;
        boolean palindrome = true;
        // Policy: ignore whitespace and letter case; compare characters from both ends.
        // Time: O(n); auxiliary space: O(1).
        while (left < right) {
            while (left < right && Character.isWhitespace(text.charAt(left))) left++;
            while (left < right && Character.isWhitespace(text.charAt(right))) right--;
            if (Character.toLowerCase(text.charAt(left)) != Character.toLowerCase(text.charAt(right)))
                palindrome = false;
            left++;
            right--;
        }
        System.out.println("Palindrome: " + palindrome);
    }
}
