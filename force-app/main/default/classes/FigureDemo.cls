public class FigureDemo {
    
    public static void callArea(Figure ref){
        System.debug(ref.area());
        if(ref instanceof Triangle){
            Triangle t = (Triangle)ref;
            t.showData();
        }
    }

}