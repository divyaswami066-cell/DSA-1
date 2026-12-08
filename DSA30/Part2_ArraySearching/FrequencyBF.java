import java.util.Scanner;

public class FrequencyBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        int[] values = new int[n];
        for (int i = 0; i < n; i++) values[i] = scanner.nextInt();
        int target = scanner.nextInt();
        int count = 0;
        // Scan the entire array for this one requested value.
        // Time: O(n) per query; auxiliary space: O(n), including the stored input array.
        for (int value : values) if (value == target) count++;
        System.out.println("Frequency of " + target + ": " + count);
    }
}
