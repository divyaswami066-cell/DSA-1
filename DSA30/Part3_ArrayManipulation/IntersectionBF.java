import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Scanner;
import java.util.Set;

public class IntersectionBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        Set<Integer> added = new HashSet<>();
        List<Integer> result = new ArrayList<>();
        // Compare every pair and add each common value only once.
        // Time: O(n*m) expected; auxiliary space: O(r), where r is the result size.
        for (int value : first) {
            for (int j = 0; j < m; j++) {
                if (second[j] == value) {
                    if (added.add(value)) result.add(value);
                    break;
                }
            }
        }
        System.out.println("Intersection (unique): " + result);
    }
}
