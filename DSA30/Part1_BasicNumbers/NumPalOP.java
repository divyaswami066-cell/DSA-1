import java.util.Scanner;

public class NumPalOP {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        long n = scanner.nextLong();
        boolean palindrome = n >= 0;
        long remaining = n;
        long place = 1;
        // Compare outer digits, then remove them. Negative values are not palindromes.
        // Time: O(d); auxiliary space: O(1).
        while (palindrome && remaining >= 10) {
            while (remaining / place >= 10) place *= 10;
            long first = remaining / place;
            long last = remaining % 10;
            if (first != last) palindrome = false;
            remaining = (remaining % place) / 10;
            place /= 100;
        }
        System.out.println("Palindrome: " + palindrome);
    }
}
