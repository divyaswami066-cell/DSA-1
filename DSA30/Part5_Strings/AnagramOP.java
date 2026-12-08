import java.util.Scanner;

public class AnagramOP {
    private static String clean(String value) {
        return value.replaceAll("\\s", "").toLowerCase();
    }
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String first = clean(scanner.nextLine());
        String second = clean(scanner.nextLine());
        boolean anagram = first.length() == second.length();
        int[] counts = new int[Character.MAX_VALUE + 1];
        // Count UTF-16 characters in one string and cancel them with the other.
        // Time: O(n+m); auxiliary space: O(1) fixed-size frequency array.
        if (anagram) {
            for (int i = 0; i < first.length(); i++) counts[first.charAt(i)]++;
            for (int i = 0; i < second.length(); i++) if (--counts[second.charAt(i)] < 0) anagram = false;
        }
        System.out.println("Anagrams: " + anagram);
    }
}
