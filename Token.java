
import java.util.LinkedList;
import java.util.Queue;

public class Token {
    public static void main(String[] args) {

        Queue<Integer> q = new LinkedList<>();

        // Add customer tokens
        q.add(101);
        q.add(102);
        q.add(103);
        q.add(104);

        // Display all pending tokens
        System.out.println("Pending Tokens: " + q);

        // Display next customer
        System.out.println("Next Customer: " + q.peek());

        // Process a customer
        System.out.println("Processed Customer: " + q.poll());

        // Display remaining tokens
        System.out.println("Pending Tokens: " + q);

        // Display total pending customers
        System.out.println("Total Pending Customers: " + q.size());
    }
}
