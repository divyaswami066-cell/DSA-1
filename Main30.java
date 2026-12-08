public class Main30 {
   
    public static void main(String[] args) {
        int n = 3;
        int[][] a = new int[n][n];
        int value = 1;

        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                a[i][j] = value;
                value++;
            }
        }

        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                System.out.print(a[i][j] + " ");
            }
            System.out.println();
        }
    }

}
