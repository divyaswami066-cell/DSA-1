
import java.util.TreeMap;
import java.util.Map;

public class City {
    public static void main(String[] args) {

        TreeMap<String, Integer> tm = new TreeMap<>();

        // Add city records (population in lakhs)
        tm.put("Chennai", 70);
        tm.put("Delhi", 200);
        tm.put("Mumbai", 125);
        tm.put("Bangalore", 85);

        // Update population
        tm.put("Chennai", 75);

        // Display cities alphabetically
        System.out.println("Cities Alphabetically:");
        System.out.println(tm);

        // Find city with highest population
        String city = "";
        int max = 0;

        for (Map.Entry<String, Integer> e : tm.entrySet()) {
            if (e.getValue() > max) {
                max = e.getValue();
                city = e.getKey();
            }
        }

        System.out.println("Highest Population: " + city + " - " + max + " lakhs");

        // Display cities above 10 lakh
        System.out.println("Cities Above 10 Lakh:");
        for (Map.Entry<String, Integer> e : tm.entrySet()) {
            if (e.getValue() > 10) {
                System.out.println(e.getKey() + " - " + e.getValue() + " lakhs");
            }
        }
    }
}
