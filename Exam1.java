
import java.util.HashSet;

public class Exam1 {
    public static void main(String[] args) {

        HashSet<Integer> set = new HashSet<>();

        // Register students
        set.add(101);
        set.add(102);
        set.add(103);

        // Prevent duplicate registration
        set.add(101);

        System.out.println("Registered Students: " + set);

        // Check student registration
        int id = 102;

        if (set.contains(id)) {
            System.out.println("Student " + id + " is Registered");
        } else {
            System.out.println("Student " + id + " is Not Registered");
        }

        // Remove cancelled registration
        set.remove(103);

        System.out.println("After Cancellation: " + set);

        // Display total participants
        System.out.println("Total Participants: " + set.size());
    }
}
