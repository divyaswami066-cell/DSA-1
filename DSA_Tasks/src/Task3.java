import java.util.HashMap;
import java.util.Map;
import java.util.Scanner;

public class Task3 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter the number of transactions: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }

        int count = scanner.nextInt();
        if (count < 0) {
            System.out.println("The number of transactions cannot be negative.");
            return;
        }

        int[] amounts = new int[count];
        for (int i = 0; i < count; i++) {
            System.out.print("Enter transaction amount " + (i + 1) + ": ");
            if (!scanner.hasNextInt()) {
                System.out.println("Please enter a valid integer.");
                return;
            }
            amounts[i] = scanner.nextInt();
        }

        System.out.print("Enter the target amount: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }
        int target = scanner.nextInt();

        Map<Integer, Integer> previousIndices = new HashMap<>();
        for (int i = 0; i < amounts.length; i++) {
            long complement = (long) target - amounts[i];

            if (complement >= Integer.MIN_VALUE && complement <= Integer.MAX_VALUE) {
                Integer previousIndex = previousIndices.get((int) complement);
                if (previousIndex != null) {
                    System.out.println("Matching transactions: " + amounts[previousIndex]
                            + " at index " + previousIndex + " and " + amounts[i]
                            + " at index " + i);
                    return;
                }
            }

            // Keep the earliest index when an amount appears more than once.
            previousIndices.putIfAbsent(amounts[i], i);
        }

        System.out.println("No matching transactions");
    }
}
