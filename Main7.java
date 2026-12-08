public class Main7 {
    public static void main(String[] args) {
        int n=785675;
        int count=0;
        if(n==0){
            count=1;
        }else{
            while(n!=0){
                n=n/10;
                count++;
            }
        }
        System.out.println("the count of digits is :"+count);
    }
}
