import java.util.Scanner;

public class RemoveDupCharsOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        boolean[] seen = new boolean[Character.MAX_VALUE + 1];
        StringBuilder result = new StringBuilder();
        // Record each UTF-16 character and append only its first occurrence.
        // Time: O(n); auxiliary space: O(1) fixed-size table plus output.
        for (int i = 0; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (!seen[ch]) { seen[ch] = true; result.append(ch); }
        }
        System.out.println("Without duplicates: " + result);
    }
}
