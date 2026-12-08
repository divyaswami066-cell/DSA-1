import java.util.Scanner;

public class VowelCountOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine();
        int count = 0;
        // Check every character once; the comparison accepts uppercase and lowercase vowels.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < text.length(); i++) {
            char ch = Character.toLowerCase(text.charAt(i));
            if (ch == 'a' || ch == 'e' || ch == 'i' || ch == 'o' || ch == 'u') count++;
        }
        System.out.println("Vowel count: " + count);
    }
}
