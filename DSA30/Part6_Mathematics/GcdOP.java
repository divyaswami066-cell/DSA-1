import java.util.Scanner;

public class GcdOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs((long) scanner.nextInt());
        long b = Math.abs((long) scanner.nextInt());
        // Euclid's rule replaces the pair (a,b) with (b,a mod b).
        // Time: O(log(min(|a|,|b|))); auxiliary space: O(1).
        while (b != 0) {
            long remainder = a % b;
            a = b;
            b = remainder;
        }
        System.out.println("GCD: " + a);
    }
}
