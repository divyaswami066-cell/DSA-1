import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class DuplicateOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Set<Integer> seen = new HashSet<>();
        boolean duplicate = false;
        // A value already in the set is a duplicate.
        // Time: O(n) expected; auxiliary space: O(n).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (!seen.add(value)) duplicate = true;
        }
        System.out.println("Contains duplicate: " + duplicate);
    }
}
