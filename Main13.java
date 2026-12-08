public class Main13 {
   
    public static void main(String[] args) {
        int[] a = {10, 25, 30, 15, 40};
        int target = 20;
        int count = 0;

        for (int i = 0; i < a.length; i++) {
            if (a[i] > target) {
                count++;
            }
        }

        System.out.println("Count: " + count);
    }
}

