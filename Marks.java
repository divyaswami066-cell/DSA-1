
import java.util.HashMap;
import java.util.Map;

public class Marks {
    public static void main(String[] args) {

        HashMap<String, Integer> hm = new HashMap<>();

        // Add student marks
        hm.put("Ravi", 85);
        hm.put("Priya", 92);
        hm.put("Amit", 35);
        hm.put("Sita", 76);

        // Update marks
        hm.put("Amit", 45);

        System.out.println("Student Marks: " + hm);

        // Search marks
        String name = "Priya";
        if (hm.containsKey(name)) {
            System.out.println(name + " Marks: " + hm.get(name));
        } else {
            System.out.println("Student not found");
        }

        // Find highest marks
        String topper = "";
        int highest = -1;
        int total = 0;

        for (Map.Entry<String, Integer> e : hm.entrySet()) {
            int marks = e.getValue();
            total += marks;

            if (marks > highest) {
                highest = marks;
                topper = e.getKey();
            }
        }

        System.out.println("Highest Marks: " + topper + " - " + highest);

        // Calculate average
        double avg = (double) total / hm.size();
        System.out.println("Average Marks: " + avg);

        // Display passed students (pass mark = 40)
        System.out.println("Passed Students:");
        for (Map.Entry<String, Integer> e : hm.entrySet()) {
            if (e.getValue() >= 40) {
                System.out.println(e.getKey() + " - " + e.getValue());
            }
        }
    }
}
