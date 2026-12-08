public class Array3 {
    public static void main(String[] args) {
        int[] a = {10, 45, 20, 70, 30};
        int largest = a[0];

        for (int i = 1; i < a.length; i++) {
            if (a[i] > largest) {
                largest = a[i];
            }
        }

        System.out.println("Largest = " + largest);
    }
}