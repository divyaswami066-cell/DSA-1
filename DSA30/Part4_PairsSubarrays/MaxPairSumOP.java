import java.util.Scanner;

public class MaxPairSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Integer largest = null, second = null;
        // Keep the two largest values; equal values still represent different positions.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (largest == null || value >= largest) {
                second = largest;
                largest = value;
            } else if (second == null || value > second) second = value;
        }
        String result = second == null ? "not enough elements" : Long.toString((long) largest + second);
        System.out.println("Maximum pair sum: " + result);
    }
}
