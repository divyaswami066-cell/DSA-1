import java.util.Scanner;

public class Task5 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Enter the number of scores: ");
        if (!scanner.hasNextInt()) {
            System.out.println("Please enter a valid integer.");
            return;
        }

        int count = scanner.nextInt();
        if (count < 0) {
            System.out.println("The number of scores cannot be negative.");
            return;
        }
        if (count == 0) {
            System.out.println("No scores were entered.");
            return;
        }

        int highest = 0;
        int secondHighest = 0;
        boolean hasHighest = false;
        boolean hasSecondHighest = false;

        for (int i = 0; i < count; i++) {
            System.out.print("Enter score " + (i + 1) + ": ");
            if (!scanner.hasNextInt()) {
                System.out.println("Please enter a valid integer.");
                return;
            }

            int score = scanner.nextInt();
            if (!hasHighest || score > highest) {
                secondHighest = highest;
                hasSecondHighest = hasHighest;
                highest = score;
                hasHighest = true;
            } else if (score < highest && (!hasSecondHighest || score > secondHighest)) {
                secondHighest = score;
                hasSecondHighest = true;
            }
        }

        if (hasSecondHighest) {
            System.out.println("Second Highest Score: " + secondHighest);
        } else {
            System.out.println("Second highest distinct score does not exist");
        }
    }
}
