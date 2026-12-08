
import java.util.LinkedHashSet;

public class Contact1 {
    public static void main(String[] args) {

        LinkedHashSet<String> set = new LinkedHashSet<>();

        // Add contacts
        set.add("Ravi");
        set.add("Priya");
        set.add("Amit");
        set.add("Sita");

        // Prevent duplicate contacts
        set.add("Ravi");

        // Display contacts
        System.out.println("All Contacts: " + set);

        // Search contact
        String name = "Priya";

        if (set.contains(name)) {
            System.out.println("Contact Found: " + name);
        } else {
            System.out.println("Contact Not Found");
        }

        // Remove a contact
        set.remove("Amit");

        // Display final contacts
        System.out.println("Final Contacts: " + set);
    }
}
