
import java.util.TreeSet;

public class Category {
    public static void main(String[] args) {

        TreeSet<String> set = new TreeSet<>();

        // Add categories
        set.add("Electronics");
        set.add("Clothing");
        set.add("Books");
        set.add("Furniture");
        set.add("Books"); // Duplicate ignored

        // Display categories
        System.out.println("Categories: " + set);

        // Search category
        String name = "Books";

        if (set.contains(name)) {
            System.out.println("Category Found: " + name);
        } else {
            System.out.println("Category Not Found");
        }

        // Remove category
        set.remove("Clothing");
        System.out.println("After Removal: " + set);

        // Display first and last categories
        System.out.println("First Category: " + set.first());
        System.out.println("Last Category: " + set.last());
    }
}
