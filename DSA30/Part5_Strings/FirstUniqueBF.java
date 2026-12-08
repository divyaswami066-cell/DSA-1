import java.util.Scanner;

public class FirstUniqueBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        Character answer = null;
        // Count each character by scanning the complete input string.
        // Time: O(n^2); auxiliary space: O(1), excluding the input string.
        for (int i = 0; i < text.length(); i++) {
            int count = 0;
            for (int j = 0; j < text.length(); j++) if (text.charAt(i) == text.charAt(j)) count++;
            if (count == 1) { answer = text.charAt(i); break; }
        }
        System.out.println("First non-repeating: " + (answer == null ? "none" : answer));
    }
}
