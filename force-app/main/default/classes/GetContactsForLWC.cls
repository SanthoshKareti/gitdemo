public class GetContactsForLWC {
    
    @AuraEnabled(cacheable = true)
    public static List<Contact> getContacts(){
        return[Select Id, Name,Account.Name, AccountId From Contact];
    }

}