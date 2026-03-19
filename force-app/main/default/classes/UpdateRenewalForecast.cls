Global class UpdateRenewalForecast implements Database.Batchable<sObject>{
	//start method to fetech the contract records
    Global Database.QueryLocator start(database.BatchableContext BC){
        string query ='SELECT id,  SBQQ__RenewalForecast__c FROM Contract WHERE SBQQ__RenewalForecast__c=false';
        return Database.getQueryLocator(query);
    }
    //execute method to update the Renewal Forecast field
    Global void execute (Database.BatchableContext BC, list<contract>contractList){
        
        for(contract var: contractList){
            var.SBQQ__RenewalForecast__c=true;
        }
        update contractList;
    }
    // Finish method to send any notifications say email
    Global void Finish(Database.BatchableContext BC){
        //send email code
    }
}