import java.util.Scanner;

public class Task1 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter the number of patient IDs: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }

        int count = scanner.nextInt();
        if (count < 0) {
            System.out.println("The number of patient IDs cannot be negative.");
            return;
        }
        if (count == 0) {
            System.out.println("No patient IDs to search.");
            return;
        }

        int[] patientIds = new int[count];
        for (int i = 0; i < count; i++) {
            System.out.print("Enter patient ID " + (i + 1) + ": ");
            if (!scanner.hasNextInt()) {
                System.out.println("Please enter a valid integer.");
                return;
            }
            patientIds[i] = scanner.nextInt();
        }

        insertionSort(patientIds);

        for (int i = 1; i < patientIds.length; i++) {
            if (patientIds[i] == patientIds[i - 1]) {
                System.out.println("Patient IDs must be unique.");
                return;
            }
        }

        System.out.print("Enter the patient ID to search for: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }
        int target = scanner.nextInt();

        int index = binarySearch(patientIds, target);
        if (index >= 0) {
            System.out.println("Patient ID " + target + " exists at index " + index
                    + " in the sorted array.");
        } else {
            System.out.println("Patient ID " + target + " does not exist.");
        }
    }

    // Insertion sort arranges the IDs before binary search.
    private static void insertionSort(int[] values) {
        for (int i = 1; i < values.length; i++) {
            int current = values[i];
            int position = i - 1;

            while (position >= 0 && values[position] > current) {
                values[position + 1] = values[position];
                position--;
            }
            values[position + 1] = current;
        }
    }

    // Binary search uses constant auxiliary space.
    private static int binarySearch(int[] values, int target) {
        int low = 0;
        int high = values.length - 1;

        while (low <= high) {
            int middle = low + (high - low) / 2;
            if (values[middle] == target) {
                return middle;
            }
            if (values[middle] < target) {
                low = middle + 1;
            } else {
                high = middle - 1;
            }
        }
        return -1;
    }
}
