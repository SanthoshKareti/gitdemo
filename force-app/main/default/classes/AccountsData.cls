public class AccountsData {
	@AuraEnabled(cacheable=true)
    public static list<Account> getAccountData(){
        list<Account>accList=[SELECT id, Name FROM Account ORDER BY CreatedDate DESC LIMIT 10];
        return accList;
    }
}