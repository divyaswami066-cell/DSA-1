import java.util.Scanner;

public class AnagramBF {
    private static String clean(String value) {
        return value.replaceAll("\\s", "").toLowerCase();
    }
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String first = clean(scanner.nextLine());
        String second = clean(scanner.nextLine());
        boolean anagram = first.length() == second.length();
        // For each character, count its occurrences in both normalized strings.
        // Time: O(n^2); auxiliary space: O(n) for normalized strings.
        for (int i = 0; anagram && i < first.length(); i++) {
            char current = first.charAt(i);
            int left = 0, right = 0;
            for (int j = 0; j < first.length(); j++) if (first.charAt(j) == current) left++;
            for (int j = 0; j < second.length(); j++) if (second.charAt(j) == current) right++;
            if (left != right) anagram = false;
        }
        System.out.println("Anagrams: " + anagram);
    }
}
