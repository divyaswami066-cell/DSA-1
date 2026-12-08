
import java.util.HashMap;
import java.util.Map;

class Employee {
    String name;
    double salary;

    Employee(String name, double salary) {
        this.name = name;
        this.salary = salary;
    }
}

public class Salary {
    public static void main(String[] args) {

        HashMap<Integer, Employee> hm = new HashMap<>();

        // Add employee records
        hm.put(101, new Employee("Ravi", 45000));
        hm.put(102, new Employee("Priya", 65000));
        hm.put(103, new Employee("Amit", 75000));
        hm.put(104, new Employee("Sita", 40000));

        // Search employee by ID
        int id = 102;

        if (hm.containsKey(id)) {
            Employee e = hm.get(id);
            System.out.println("Employee: " + e.name);
            System.out.println("Salary: " + e.salary);
        } else {
            System.out.println("Employee Not Found");
        }

        // Update employee salary
        hm.get(101).salary = 55000;
        System.out.println("Updated Ravi Salary: "
                + hm.get(101).salary);

        // Remove employee record
        hm.remove(104);
        System.out.println("Employee 104 Removed");

        // Display employees earning above 50000
        System.out.println("Employees earning above 50000:");

        for (Map.Entry<Integer, Employee> entry : hm.entrySet()) {
            Employee e = entry.getValue();

            if (e.salary > 50000) {
                System.out.println(entry.getKey() + " "
                        + e.name + " " + e.salary);
            }
        }
    }
}
