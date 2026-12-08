import java.util.Arrays;
import java.util.Scanner;

public class MergeSortedBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        int[] result = new int[n + m];
        System.arraycopy(first, 0, result, 0, n);
        System.arraycopy(second, 0, result, n, m);
        // Concatenate, then sort the complete result.
        // Time: O((n+m) log(n+m)); auxiliary space: O(n+m).
        Arrays.sort(result);
        System.out.println("Merged: " + Arrays.toString(result));
    }
}
