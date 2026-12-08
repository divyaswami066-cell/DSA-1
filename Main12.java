public class Main12 {
    
    public static void main(String[] args) {
        int[] a = {10, 20, 30, 40};
        int sum = 0;

        for (int i = 0; i < a.length; i++) {
            sum = sum + a[i];
        }

        double average =  sum / 4 ;
        System.out.println("Average: " + average);
    }
}

