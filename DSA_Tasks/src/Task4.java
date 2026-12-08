import java.util.Arrays;
import java.util.Scanner;

public class Task4 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.println("Choose the input:");
        System.out.println("1. Given example [0, 25, 0, 40, 15, 0, 30]");
        System.out.println("2. Enter custom stock quantities");
        System.out.print("Enter 1 or 2: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid choice.");
            return;
        }

        int choice = scanner.nextInt();
        int[] quantities;

        if (choice == 1) {
            quantities = new int[] {0, 25, 0, 40, 15, 0, 30};
        } else if (choice == 2) {
            System.out.print("Enter the number of quantities: ");
            if (!scanner.hasNextInt()) {
                System.out.println("Please enter a valid integer.");
                return;
            }

            int count = scanner.nextInt();
            if (count < 0) {
                System.out.println("The number of quantities cannot be negative.");
                return;
            }

            quantities = new int[count];
            for (int i = 0; i < count; i++) {
                System.out.print("Enter quantity " + (i + 1) + ": ");
                if (!scanner.hasNextInt()) {
                    System.out.println("Please enter a valid integer.");
                    return;
                }
                quantities[i] = scanner.nextInt();
            }
        } else {
            System.out.println("Choice must be 1 or 2.");
            return;
        }

        System.out.println("Before rearrangement: " + Arrays.toString(quantities));
        moveZerosToEnd(quantities);
        System.out.println("After rearrangement:  " + Arrays.toString(quantities));
    }

    // Compact non-zero values in order, then fill the remaining positions with zero.
    private static void moveZerosToEnd(int[] values) {
        int nextNonZero = 0;
        for (int value : values) {
            if (value != 0) {
                values[nextNonZero] = value;
                nextNonZero++;
            }
        }

        while (nextNonZero < values.length) {
            values[nextNonZero] = 0;
            nextNonZero++;
        }
    }
}
