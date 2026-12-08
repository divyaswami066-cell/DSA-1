
import java.util.PriorityQueue;
import java.util.Comparator;

class Patient {
    int id;
    String name;
    int priority;

    Patient(int id, String name, int priority) {
        this.id = id;
        this.name = name;
        this.priority = priority;
    }
}

public class Hospital {
    public static void main(String[] args) {

        PriorityQueue<Patient> pq = new PriorityQueue<>(
            Comparator.comparingInt(p -> p.priority)
        );

        pq.add(new Patient(101, "Ravi", 3));
        pq.add(new Patient(102, "Priya", 1));
        pq.add(new Patient(103, "Amit", 2));

        // Add a new patient
        pq.add(new Patient(104, "Sita", 1));

        System.out.println("Hospital Emergency Management");

        // Display next patient
        Patient p = pq.peek();
        if (p != null) {
            System.out.println("Next Patient: " + p.name);
        }

        // Process patients by priority
        while (!pq.isEmpty()) {
            p = pq.poll();

            System.out.println("Treating: " + p.id + " "
                    + p.name + " Priority: " + p.priority);
        }
    }
}
