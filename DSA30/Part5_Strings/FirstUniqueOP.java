import java.util.Scanner;

public class FirstUniqueOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int[] counts = new int[Character.MAX_VALUE + 1];
        // Count once, then find the earliest character whose count is one.
        // Time: O(n); auxiliary space: O(1) fixed-size frequency array.
        for (int i = 0; i < text.length(); i++) counts[text.charAt(i)]++;
        Character answer = null;
        for (int i = 0; i < text.length(); i++)
            if (counts[text.charAt(i)] == 1) { answer = text.charAt(i); break; }
        System.out.println("First non-repeating: " + (answer == null ? "none" : answer));
    }
}
