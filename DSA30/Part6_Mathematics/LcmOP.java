import java.util.Scanner;

public class LcmOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs((long) scanner.nextInt());
        long b = Math.abs((long) scanner.nextInt());
        long x = a, y = b;
        // Divide before multiplying. Int inputs keep the exact result within a long.
        // Time: O(log(min(a,b))); auxiliary space: O(1).
        while (y != 0) {
            long remainder = x % y;
            x = y;
            y = remainder;
        }
        long lcm = (a == 0 || b == 0) ? 0 : (a / x) * b;
        System.out.println("LCM: " + lcm);
    }
}
