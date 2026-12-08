
import java.util.ArrayList;
import java.util.Collections;

public class Movie {
    public static void main(String[] args) {

        ArrayList<String> list = new ArrayList<>();

        // Add movies without duplicates
        if (!list.contains("Avatar"))
            list.add("Avatar");

        if (!list.contains("Titanic"))
            list.add("Titanic");

        if (!list.contains("Inception"))
            list.add("Inception");

        // Try adding a duplicate
        if (!list.contains("Avatar")) {
            list.add("Avatar");
        } else {
            System.out.println("Duplicate movie not allowed");
        }

        // Display all movies
        System.out.println("Movie Watchlist: " + list);

        // Search movie
        String movie = "Titanic";
        if (list.contains(movie)) {
            System.out.println(movie + " is in the watchlist");
        } else {
            System.out.println(movie + " not found");
        }

        // Remove watched movie
        list.remove("Titanic");
        System.out.println("After Watching: " + list);

        // Display movies alphabetically
        Collections.sort(list);
        System.out.println("Alphabetical Order: " + list);
    }
}
