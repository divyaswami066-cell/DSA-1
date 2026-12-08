import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class Task2 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter the number of order IDs: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }

        int count = scanner.nextInt();
        if (count < 0) {
            System.out.println("The number of order IDs cannot be negative.");
            return;
        }

        Set<Integer> seenIds = new HashSet<>();
        Set<Integer> duplicateIds = new HashSet<>();

        for (int i = 0; i < count; i++) {
            System.out.print("Enter order ID " + (i + 1) + ": ");
            if (!scanner.hasNextInt()) {
                System.out.println("Please enter a valid integer.");
                return;
            }

            int orderId = scanner.nextInt();
            if (!seenIds.add(orderId)) {
                duplicateIds.add(orderId);
            }
        }

        if (duplicateIds.isEmpty()) {
            System.out.println("No duplicate order IDs found.");
        } else {
            System.out.println("Duplicate order IDs: " + duplicateIds);
        }
    }
}
