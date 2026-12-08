import java.util.Scanner;

public class SecondLargestOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        Integer largest = null;
        Integer second = null;
        // Update the two distinct largest values in one pass.
        // Time: O(n); auxiliary space: O(1).
        for (int i = 0; i < n; i++) {
            int value = scanner.nextInt();
            if (largest == null || value > largest) {
                if (largest != null) second = largest;
                largest = value;
            } else if (value != largest && (second == null || value > second)) {
                second = value;
            }
        }
        System.out.println("Second-largest distinct: " + (second == null ? "not found" : second));
    }
}
