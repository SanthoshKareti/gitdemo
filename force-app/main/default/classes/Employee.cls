public class Employee {
    
    //Instance variables
    String empName;
    Integer empNo;
    Decimal empSalary;
    
    //class variables
    static String companyName = 'Argano';//Lifetime is entire transaction
    public static string getCompanyname(){
        return companyName;
    }
    
    public void setData(String empName, Integer empNo,Decimal empSalary){
        this.empName = empName;
        this.empNo = empNo;
        this.empSalary = empSalary;
    }
    
    public void display(){
        system.debug('Employee No: ' +this.empNo );
        system.debug('Employee Name: ' +this.empName );
        system.debug('Employee Salary: ' +this.empSalary );
        
    }
    

}