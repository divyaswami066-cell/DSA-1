import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Scanner;
import java.util.Set;

public class IntersectionOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        Set<Integer> secondValues = new HashSet<>();
        for (int i = 0; i < m; i++) {
            secondValues.add(scanner.nextInt());
        }
        Set<Integer> added = new HashSet<>();
        List<Integer> result = new ArrayList<>();
        // Look up each first-array value and add each shared value only once.
        // Time: O(n+m) expected; auxiliary space: O(m+r), where r is the result size.
        for (int value : first) {
            if (secondValues.contains(value) && added.add(value)) result.add(value);
        }
        System.out.println("Intersection (unique): " + result);
    }
}
