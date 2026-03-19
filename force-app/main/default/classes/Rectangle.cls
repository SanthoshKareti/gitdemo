public class Rectangle extends Figure {
    public Rectangle(Double dim1, Double dim2){
        super(dim1, dim2);
    }
    public override Double area(){
        return dim1*dim2;
    }

}