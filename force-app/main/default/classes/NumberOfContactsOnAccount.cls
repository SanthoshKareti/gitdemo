public class NumberOfContactsOnAccount {

    public static void UpdateContactCountOnAccount(list<Contact>conList){
        set<id>accID=new set<id>();
        for(Contact con:conList){
            accID.add(con.AccountId);
        }
        
        List<Account>accList=[SELECT id,Number_of_Contacts__c, (Select Id from Contacts) FROM Account WHERE Id IN:accID];
        List<Account>accountToUpdate=new List<Account>();
        for(Account acc:accList){
           Account accUpdate=new Account();
           accUpdate.id=acc.id;
           accUpdate.Number_of_Contacts__c=acc.contacts.size(); 
           accountToUpdate.add(accUpdate);
        }
        try{
                update accountToUpdate;
            }catch(Exception e){
                System.debug('Error in updating Account: '+e);
            }
    }
}