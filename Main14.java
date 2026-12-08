public class Main14 {
   
    public static void main(String[] args) {
        int[] a = {30, 10, 50, 5, 20};
        int smallest = a[0];

        for (int i = 1; i < a.length; i++) {
            if (a[i] < smallest) {
                smallest = a[i];
            }
        }

        System.out.println("Smallest: " + smallest);
    }

}
