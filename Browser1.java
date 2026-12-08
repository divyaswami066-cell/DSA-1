
import java.util.LinkedList;

public class Browser1{
    public static void main(String[] args) {

        LinkedList<String> history = new LinkedList<>();

        // Add visited websites
        history.add("google.com");
        history.add("youtube.com");
        history.add("github.com");
        history.add("wikipedia.org");

        // Display browsing history
        System.out.println("Browser History: " + history);

        // Remove a particular URL
        history.remove("youtube.com");
        System.out.println("After Removing URL: " + history);

        // Display most recently visited website
        System.out.println("Recently Visited: " + history.getLast());

        // Clear complete history
        history.clear();
        System.out.println("After Clearing History: " + history);
    }
}
