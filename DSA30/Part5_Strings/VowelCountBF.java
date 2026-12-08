import java.util.Scanner;

public class VowelCountBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String text = scanner.nextLine().toLowerCase();
        int count = 0;
        // Compare each character to each of the five vowels.
        // Time: O(n); auxiliary space: O(n) for the lowercase copy.
        for (int i = 0; i < text.length(); i++)
            for (char vowel : new char[] {'a', 'e', 'i', 'o', 'u'})
                if (text.charAt(i) == vowel) count++;
        System.out.println("Vowel count: " + count);
    }
}
