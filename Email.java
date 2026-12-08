
import java.util.HashSet;

public class Email {
    public static void main(String[] args) {

        HashSet<String> set = new HashSet<>();

        // Add email addresses
        set.add("ravi@gmail.com");
        set.add("priya@gmail.com");
        set.add("amit@gmail.com");

        // Prevent duplicate emails
        set.add("ravi@gmail.com");

        System.out.println("Unique Emails: " + set);

        // Search an email
        String email = "priya@gmail.com";

        if (set.contains(email)) {
            System.out.println("Email Found: " + email);
        } else {
            System.out.println("Email Not Found");
        }

        // Remove an email
        set.remove("amit@gmail.com");

        // Display final email list
        System.out.println("Final Email List: " + set);
    }
}
