public class Student extends person implements Flyer{
    String subject;
    Integer rollNo;
    Integer score;
    
    public void takeoff(){
        
    }
     public void fly(){
        
    }
    
    public void land(){
        
    }
    
    
    public void setData(String name, Integer age, String gender,
                        String subject, Integer rollNo, Integer score){
        super.setData(name, age, gender);
        this.subject = subject;
        this.rollNo = rollNo;
        this.score = score;
    }
    
     override public void displayData(){
         super.displayData();
        System.debug(subject + '::' + rollNo + '::' + score);
    }
    
    

}