public class Array5 {
    public static void main(String[] args) {
        int[] a = {10, 20, 30, 40, 50};
        int target = 40;
        int index = -1;

        for (int i = 0; i < a.length; i++) {
            if (a[i] == target) {
                index = i;
                break;
            }
        }

        if (index != -1) {
            System.out.println("Found at index " + index);
        } else {
            System.out.println("Not found");
        }
    }
}