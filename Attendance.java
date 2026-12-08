
import java.util.LinkedList;

public class Attendance {
    public static void main(String[] args) {

        LinkedList<Integer> list = new LinkedList<>();

        // Add employees when they check in
        list.add(101);
        list.add(102);
        list.add(103);
        list.add(104);

        // Remove employee when they check out
        list.remove(Integer.valueOf(102));

        // Display present employees
        System.out.println("Present Employees: " + list);

        // Search employee
        int id = 103;

        if (list.contains(id)) {
            System.out.println("Employee " + id + " is Present");
        } else {
            System.out.println("Employee " + id + " is Absent");
        }

        // Display total employees present
        System.out.println("Total Employees Present: " + list.size());
    }
}
