public class Main15 {
    
    public static void main(String[] args) {
        int[] a = {10, 20, 30, 40};
        boolean allPositive = true;

        for (int i = 0; i < a.length; i++) {
            if (a[i] <= 0) {
                allPositive = false;
                break;
            }
        }

        if (allPositive) {
            System.out.println("All are positive");
        } else {
            System.out.println("Not all are positive");
        }
    }

}
