import java.util.Scanner;

public class NaturalSumOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = scanner.nextInt();
        if (n < 0) {
            System.out.println("Sum: invalid N");
            return;
        }
        long first = n, second = (long) n + 1;
        // Divide the even factor before multiplying; long safely stores an int N result.
        // Time: O(1); auxiliary space: O(1).
        if (first % 2 == 0) first /= 2;
        else second /= 2;
        System.out.println("Sum: " + (first * second));
    }
}
