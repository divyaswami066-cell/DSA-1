
import java.util.*;

public class Exam {
    public static void main(String[] args) {

        ArrayList<String> questions = new ArrayList<>();
        HashMap<Integer, Integer> scores = new HashMap<>();
        HashSet<Integer> students = new HashSet<>();
        Queue<Integer> waiting = new LinkedList<>();
        TreeMap<Integer, Integer> ranking = new TreeMap<>();

        Scanner sc = new Scanner(System.in);

        // Add questions
        questions.add("1. Java is a programming language? (1=Yes, 0=No)");
        questions.add("2. Is 2 + 2 = 4? (1=Yes, 0=No)");

        // Display questions
        System.out.println("Examination Questions:");
        for (String q : questions) {
            System.out.println(q);
        }

        // Register students
        System.out.print("Enter number of students: ");
        int n = sc.nextInt();

        for (int i = 0; i < n; i++) {
            System.out.print("Enter Student ID: ");
            int id = sc.nextInt();

            if (students.add(id)) {
                waiting.offer(id);
                System.out.println("Student Registered");
            } else {
                System.out.println("Student Already Registered");
            }
        }

        // Conduct examination
        while (!waiting.isEmpty()) {
            int id = waiting.poll();
            int score = 0;

            System.out.println("Exam for Student ID: " + id);

            System.out.print("Answer Q1 (1 or 0): ");
            if (sc.nextInt() == 1) {
                score++;
            }

            System.out.print("Answer Q2 (1 or 0): ");
            if (sc.nextInt() == 1) {
                score++;
            }

            scores.put(id, score);
            ranking.put(id, score);
        }

        // Display results
        System.out.println("\nExamination Results:");
        for (int id : scores.keySet()) {
            System.out.println("Student ID: " + id
                    + " Score: " + scores.get(id));
        }

        // Display registered students
        System.out.println("\nRegistered Students: " + students);

        // Display ranking sorted by student ID
        System.out.println("\nStudent Rankings (by ID):");
        for (int id : ranking.keySet()) {
            System.out.println("Student ID: " + id
                    + " Score: " + ranking.get(id));
        }

        sc.close();
    }
}
