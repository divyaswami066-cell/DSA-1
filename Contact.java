
import java.util.HashMap;

public class Contact {
    public static void main(String[] args) {

        HashMap<String, String> hm = new HashMap<>();

        // Add contacts
        hm.put("Ravi", "9876543210");
        hm.put("Priya", "9876501234");
        hm.put("Amit", "9123456780");

        System.out.println("All Contacts: " + hm);

        // Check whether contact exists
        String name = "Ravi";
        if (hm.containsKey(name)) {
            System.out.println(name + " already exists");
        } else {
            hm.put(name, "9876543210");
            System.out.println("Contact added");
        }

        // Search contact
        name = "Priya";
        if (hm.containsKey(name)) {
            System.out.println(name + " Number: " + hm.get(name));
        } else {
            System.out.println("Contact not found");
        }

        // Update mobile number
        hm.put("Priya", "9999999999");
        System.out.println("Updated Priya: " + hm.get("Priya"));

        // Delete contact
        hm.remove("Amit");
        System.out.println("Amit deleted");

        // Display all contacts
        System.out.println("Final Contacts:");
        for (String n : hm.keySet()) {
            System.out.println(n + " - " + hm.get(n));
        }
    }
}
