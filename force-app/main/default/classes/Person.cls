virtual public class Person {
    
    String name;
    Integer age;
    String gender;
    
    public void setData(String name, Integer age, String gender){
        this.name = name;
        this.age = age;
        this.gender = gender;
    }
    
    virtual public void displayData(){
        System.debug(name + '::' + age + '::' + gender);
    }

}