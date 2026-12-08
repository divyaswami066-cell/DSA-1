
import java.util.Stack;

public class Browser {
    public static void main(String[] args) {

        Stack<String> st = new Stack<>();

        // Visit pages
        st.push("google.com");
        st.push("youtube.com");
        st.push("github.com");

        System.out.println("Current Page: " + st.peek());
        System.out.println("Navigation History: " + st);

        // Back operation
        if (st.size() > 1) {
            st.pop();
            System.out.println("Previous Page: " + st.peek());
        } else {
            System.out.println("No previous page exists");
        }

        System.out.println("Current Page: " + st.peek());
        System.out.println("Navigation History: " + st);

        // Handle back when no previous page exists
        while (st.size() > 1) {
            st.pop();
        }

        System.out.println("Current Page: " + st.peek());
        System.out.println("Back Operation:");

        if (st.size() > 1) {
            st.pop();
            System.out.println("Previous Page: " + st.peek());
        } else {
            System.out.println("No previous page exists");
        }
    }
}
