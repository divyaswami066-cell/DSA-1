
import java.util.Stack;

public class Undo {
    public static void main(String[] args) {

        Stack<String> st = new Stack<>();

        // Add operations
        st.push("Type Hello");
        st.push("Type World");
        st.push("Delete World");

        System.out.println("Operation History: " + st);

        // Display last performed operation
        if (!st.isEmpty()) {
            System.out.println("Last Operation: " + st.peek());
        }

        // Undo the last operation
        if (!st.isEmpty()) {
            System.out.println("Undo Operation: " + st.pop());
        }

        // Display history after undo
        System.out.println("History After Undo: " + st);

        // Handle empty stack
        while (!st.isEmpty()) {
            st.pop();
        }

        if (st.isEmpty()) {
            System.out.println("No operations to undo");
        }
    }
}
