abstract public class Figure {
    
    protected double dim1,dim2;
    
    public Figure(Double dim1, Double dim2){
        this.dim1 = dim1;
        this.dim2 = dim2;
        
    }
    
    abstract public double area();
        
    

}