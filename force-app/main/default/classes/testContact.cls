public class testContact {
    public static void updateAccount(List<contact>conList){
        set<Id>accId=new set<Id>();
        for(Contact c: conList){
            accId.add(c.accountId);
        }
        list<Contact>totalConList=[SELECT id,name FROM contact WHERE accountId=:accId];
        set<string>conName=new set<string>();
        for(contact c:totalConList){
            conName.add(c.Name);
        }
        Account ac=[SELECT ID, Description FROM account WHERE id=:accId];
        List<string>accName=new list<string>();
        if(ac.Description!=null){
             accName=ac.Description.split(',');
        }
       
        
        for(string con:conName){
            if(!accName.contains(con)){
                if(ac.Description!=null){
                    ac.Description=ac.Description+','+con;
                }else{
                    ac.Description=con;
                }
                
            }
        }
        update ac;
    }
}