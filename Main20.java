public class Main20 {
    
    public static void main(String[] args) {
        int[] a = {10, 20, 10, 30, 20};

        for (int i = 0; i < a.length; i++) {
            for (int j = i + 1; j < a.length; j++) {
                if (a[i] == a[j]) {
                    System.out.println(a[i] + " matches at indexes "
                            + i + " and " + j);
                }
            }
        }
    }

}
