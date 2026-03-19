public class SOQLQuery {
    
    public static void singleRecord(){
        //SOQL return types
        //1. A Single Sobject
        String sid = '';
        Id salesforceId = '';
        Account acc = [SELECT Name, Rating, Type, Website
                                FROM Account where id = :salesforceId];
        
        Integer count =  [SELECT count() 
                         FROM Account];
    }
    
    public static void basicQueries(){
        //SOQL return types
        //1.List of sobject records
        List<Account> accList = [SELECT Name, Rating, Type, Website
                                FROM Account];
        Integer count =1;
        for(Account acc :accList){
            
            if(count == 1){
                acc.AnnualRevenue = 10;
            }
            count++;
            
        System.debug(acc.Name + ' : ' + acc.Rating + ' : ' + acc.Type
                    + ' : ' + acc.AnnualRevenue);
    }

    }
    public static void childToParent(){
        // Fetch all the contacts and their associated account details
        
        List<Contact> conList = [SELECT Name, Email, Account.Name, Account.Rating 
                                FROM Contact where accountId = null];
        for(Contact con : conList){
            System.debug(con.Name + '::' + con.Account.Name);
        }
    }
    
    public static void parentToChild(){
        List<Account> accList = [SELECT Name, Rating, (SELECT Name,Email From Contacts) FROM Account];
        for(Account acc : accList){
            System.debug(acc.Name);
            List<Contact> cons = acc.Contacts;
            for(Contact con : cons){
                System.debug(con.Name);
            }
        }
        //Fetch Account Names who donot have associated Contacts
        List<Account> acList = [SELECT Name FROM Account 
                               Where Id NOT IN (SELECT accountId FROM Contact)];
        //Fetch Account Names who have associated Contacts
        List<Account> acccList = [SELECT Name FROM Account 
                               Where Id IN (SELECT accountId FROM Contact)];
    }
    public static void soslQuery(){
        List<List<sObject>> records = [FIND 'United' IN NAME FIELDS RETURNING Account(Name,Type WHERE AnnualRevenue > 50000 limit 2),
                                      Contact(Name,Email,Phone),
                                      Opportunity(Name,Closedate)];
        List<Account> accccList = records[0];
        for(sobject acc : (list<Account>) records[0]){
            
        }
        
    }
    public static void standaloneDML(){
        Contact c1 = new Contact(FirstName = 'john',LastName = 'Ratnam');
        Contact c2 = New Contact(FirstName = 'Ragnar');
        List<Contact> conList = New List<Contact>{c1,c2};
            try{
                
                insert conList;
            }
        catch(DmlException ex){
            Error_Log__c log = new Error_Log__c();
            log.Trace__c = ex.getStackTraceString();
            insert log;
        }
        
        
     }
    public static void databaseDML(){
        Contact c1 = new Contact(FirstName = 'john',LastName = 'Ratnam');
        Contact c2 = New Contact(FirstName = 'Ragnar');
        List<Contact> connList = New List<Contact>{c1,c2};
            
                
                List<Database.SaveResult> srList = database.insert(connList,false) ;
                for(Database.SaveResult sr : srList){
                    if(sr.isSuccess()){
                        
                    }
                    else{
                        for(Database.Error err : sr.getErrors()){
                            Error_Log__c log = New Error_Log__c();
                            log.Trace__c = err.getMessage();
                            insert log;
                        }
                    }
                }
            
        
    }
    
    
    
}