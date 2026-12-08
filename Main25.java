public class Main25 {
   
    public static void main(String[] args) {
        int n = 20;
        int power = 1;

        while (power <= n / 2) {
            power = power * 2;
        }

        System.out.println("Largest power: " + power);
    }

}
