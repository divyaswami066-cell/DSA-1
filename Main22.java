public class Main22 {
    
    public static void main(String[] args) {
        int n = 625;
        int count = 0;

        while (n > 0) {
            n = n / 5;
            count++;
        }

        System.out.println("Divisions: " + count);
    }

}
