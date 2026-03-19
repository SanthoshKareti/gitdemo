public class Alist {
        List<Account> accList = [SELECT Name, Industry, Rating FROM Account];
        
        public List<Account> getAccount(){
            return accList ;
        }

}