import java.util.Arrays;
import java.util.Scanner;

public class MergeSortedOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] first = new int[n];
        for (int i = 0; i < n; i++) first[i] = scanner.nextInt();
        int m = scanner.nextInt();
        int[] second = new int[m];
        for (int i = 0; i < m; i++) second[i] = scanner.nextInt();
        int[] result = new int[n + m];
        int i = 0, j = 0, k = 0;
        // Repeatedly copy the smaller front value; append remaining values afterward.
        // Time: O(n+m); auxiliary space: O(n+m) for the merged result.
        while (i < n && j < m) result[k++] = first[i] <= second[j] ? first[i++] : second[j++];
        while (i < n) result[k++] = first[i++];
        while (j < m) result[k++] = second[j++];
        System.out.println("Merged: " + Arrays.toString(result));
    }
}
