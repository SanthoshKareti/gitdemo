@isTest
public class UpdateRenewalForecastTest {
	
    @isTest
    public static void testContractUpdate(){
        list<contract>conList=new list<contract>();
        for(integer i=0; i<=1; i++){
            
            contract conVar=new contract();
                conVar.AccountId='0015i00000YERkQAAX';
            	conVar.Status='Draft';
            	conVar.StartDate=Date.today();
                conVar.ContractTerm=4;
            	conList.add(conVar);
        }
        insert conList;
        test.startTest();
        UpdateRenewalForecast myBatchClass=new UpdateRenewalForecast();
        Database.executeBatch(myBatchClass);
        test.stopTest();
        
        Contract conData= [SELECT id, AccountId,SBQQ__RenewalForecast__c from Contract WHERE AccountId='0015i00000YERkQAAX' LIMIT 1];
        system.assertEquals(true, conData.SBQQ__RenewalForecast__c);
    }
}