public class Calculator {
    
    public static decimal calculate(string operation, integer a, integer b){
        decimal c;
        if(operation == 'add'){
            c = a+b;
        }else if(operation == 'sub'){
            c = a-b;
        }else if(operation == 'mul'){
            c = a*b;
        }else{
            c = a/b;
        }
        return c;
    }

}