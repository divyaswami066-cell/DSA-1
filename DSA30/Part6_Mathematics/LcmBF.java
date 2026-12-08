import java.util.Scanner;

public class LcmBF {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long a = Math.abs((long) scanner.nextInt());
        long b = Math.abs((long) scanner.nextInt());
        long lcm = 0;
        // Zero has LCM zero; otherwise test successive multiples of the larger magnitude.
        // Time: O(a*b) worst case; auxiliary space: O(1).
        if (a != 0 && b != 0) {
            long candidate = Math.max(a, b);
            while (candidate % a != 0 || candidate % b != 0) candidate += Math.max(a, b);
            lcm = candidate;
        }
        System.out.println("LCM: " + lcm);
    }
}
