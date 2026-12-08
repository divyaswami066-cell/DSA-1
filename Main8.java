public class Main8 {
  
    public static void main(String[] args) {
        int n=123;
        int product=1;
        if(n==0){
            product=1;
        }
        else{while(n>0){
            int digit=n%10;
            product=product*digit;
            n=n/10;
            }
        }
        System.out.println(""+product);
    }
}

