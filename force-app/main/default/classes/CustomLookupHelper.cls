public class CustomLookupHelper {
    @AuraEnabled(cacheable = true)
    public static List<Contact> getAccounts(){
        List<Contact> conList = [SELECT Id, lastName, firstName, AccountId FROM Contact];
        return conList;
    } 
}