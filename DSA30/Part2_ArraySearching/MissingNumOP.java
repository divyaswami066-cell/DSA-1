import java.util.Scanner;

public class MissingNumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        long expectedSum = (long) n * (n + 1) / 2;
        long actualSum = 0;
        // The input is N followed by N-1 distinct values drawn from 1 through N.
        // Time: O(n) including reading the input (O(1) arithmetic after input); auxiliary space: O(1).
        for (int i = 0; i < n - 1; i++) actualSum += scanner.nextInt();
        System.out.println("Missing number: " + (expectedSum - actualSum));
    }
}
