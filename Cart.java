
import java.util.ArrayList;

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

public class Cart {
    public static void main(String[] args) {

        ArrayList<Product> cart = new ArrayList<>();

        // Add products
        cart.add(new Product("Laptop", 50000, 1));
        cart.add(new Product("Mouse", 500, 2));
        cart.add(new Product("Keyboard", 1000, 1));

        // Update quantity
        cart.get(1).quantity = 3;

        // Remove product
        cart.remove(2);

        // Display cart and calculate total
        double total = 0;

        System.out.println("Shopping Cart:");

        for (Product p : cart) {
            double amount = p.price * p.quantity;

            System.out.println(p.name + " Price: " + p.price
                    + " Quantity: " + p.quantity
                    + " Amount: " + amount);

            total += amount;
        }

        System.out.println("Total Cart Amount: " + total);
    }
}
