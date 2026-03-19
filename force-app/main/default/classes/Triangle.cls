public class Triangle extends Figure {
    public Triangle(Double dim1, Double dim2){
        super(dim1, dim2);
    }
    public override Double area(){
        return 0.5*dim1*dim2;
    }
    
    public void showData(){
        System.debug(area());
    }

}