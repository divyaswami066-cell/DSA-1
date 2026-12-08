import java.util.Scanner;

public class StringPalBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String original = scanner.nextLine();
        String normalized = original.replaceAll("\\s", "").toLowerCase();
        String reversed = new StringBuilder(normalized).reverse().toString();
        // Policy: ignore whitespace and letter case; compare the normalized reverse.
        // Time: O(n); auxiliary space: O(n).
        System.out.println("Palindrome: " + normalized.equals(reversed));
    }
}
