import java.util.Scanner;

public class RemoveDupCharsBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        StringBuilder result = new StringBuilder();
        // Search the kept prefix before appending each character.
        // Time: O(n^2); auxiliary space: O(n) for the result.
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (result.indexOf(String.valueOf(ch)) < 0) result.append(ch);
        }
        System.out.println("Without duplicates: " + result);
    }
}
