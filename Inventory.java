
import java.util.HashMap;
import java.util.Map;

class Product {
    String name;
    double price;
    int quantity;

    Product(String name, double price, int quantity) {
        this.name = name;
        this.price = price;
        this.quantity = quantity;
    }
}

public class Inventory {
    public static void main(String[] args) {

        HashMap<Integer, Product> hm = new HashMap<>();

        // Add products
        hm.put(101, new Product("Laptop", 50000, 5));
        hm.put(102, new Product("Mouse", 500, 15));
        hm.put(103, new Product("Keyboard", 1000, 8));

        // Update stock quantity
        hm.get(101).quantity = 7;

        // Search product by ID
        int id = 102;
        if (hm.containsKey(id)) {
            Product p = hm.get(id);
            System.out.println("Product: " + p.name);
            System.out.println("Price: " + p.price);
            System.out.println("Stock: " + p.quantity);
        } else {
            System.out.println("Product not found");
        }

        // Display products with stock below 10
        System.out.println("\nLow Stock Products:");
        for (Map.Entry<Integer, Product> e : hm.entrySet()) {
            Product p = e.getValue();

            if (p.quantity < 10) {
                System.out.println(e.getKey() + " " + p.name
                        + " Stock: " + p.quantity);
            }
        }

        // Calculate total inventory value
        double total = 0;

        for (Product p : hm.values()) {
            total += p.price * p.quantity;
        }

        System.out.println("\nTotal Inventory Value: " + total);
    }
}
