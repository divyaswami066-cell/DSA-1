
import java.util.LinkedHashMap;

public class Registration {
    public static void main(String[] args) {

        LinkedHashMap<Integer, String> hm = new LinkedHashMap<>();

        // Add registrations
        hm.put(101, "Ravi");
        hm.put(102, "Priya");
        hm.put(103, "Amit");

        // Display registration order
        System.out.println("Registration List: " + hm);

        // Add new registration
        hm.put(104, "Sita");

        // Remove cancelled registration
        hm.remove(102);
        System.out.println("After Cancellation: " + hm);

        // Search student by ID
        int id = 103;

        if (hm.containsKey(id)) {
            System.out.println("Student Found: " + hm.get(id));
        } else {
            System.out.println("Student Not Found");
        }

        // Display students in registration order
        System.out.println("Students in Registration Order:");
        for (Integer key : hm.keySet()) {
            System.out.println(key + " - " + hm.get(key));
        }
    }
}
