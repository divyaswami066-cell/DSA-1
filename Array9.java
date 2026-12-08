
public class Array9 {
    public static void main(String[] args) {
        int[] a = {10, 20, 30, 20};
        boolean duplicate = false;

        for (int i = 0; i < a.length; i++) {
            for (int j = i + 1; j < a.length; j++) {
                if (a[i] == a[j]) {
                    duplicate = true;
                    break;
                }
            }

            if (duplicate) {
                break;
            }
        }

        if (duplicate) {
            System.out.println("Duplicate found");
        } else {
            System.out.println("No duplicates");
        }
    }
}
