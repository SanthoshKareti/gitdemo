public class MassEditHandler {
    
    public static map<String,List<String>> picklistValueMap = new map<String,List<String>>();
    
    /*@auraEnabled(cacheable = true)
public static List<SBQQ__QuoteLine__c> getQleDetails(String quoteId){
return [SELECT SBQQ__ProductName__c, SBQQ__Quantity__c, SBQQ__ProductCode__c, License_Type__c, SBQQ__ListPrice__c, Demo__c, SBQQ__AdditionalDiscount__c, SBQQ__NetPrice__c, SBQQ__NetTotal__c 
FROM SBQQ__QuoteLine__c Where SBQQ__Quote__c =: quoteId];
}*/
    @auraEnabled(cacheable = true)
    public static wrapAccount getQleFieldSet(String quoteId){
        List<String> fieldList = new List<String>();
        map<String,String>labelMap=new map<String,String>();
        map<String,String>typeMap=new map<String, String>();
        String fieldType;
        SBQQ__Quote__c qot = [Select id,EditLinesFieldSetName__c from SBQQ__Quote__c Where id =: quoteId];
        
        if(qot.EditLinesFieldSetName__c != null){
            List<Schema.FieldSetMember> fieldSetFields = Schema.SObjectType.SBQQ__QuoteLine__c.fieldSets.getMap().get(qot.EditLinesFieldSetName__c).getFields();
            
            for(Schema.FieldSetMember fields :fieldSetFields){
                fieldList.add(fields.getSObjectField().getDescribe().getName());
                if(fields.getSObjectField().getDescribe().getName() != 'SBQQ__ProductName__c' &&
                   fields.getSObjectField().getDescribe().getName() != 'SBQQ__ProductCode__c' &&
                   fields.getSObjectField().getDescribe().getName() !='SBQQ__NetTotal__c' &&
                   fields.getSObjectField().getDescribe().getName() != 'SBQQ__NetPrice__c'){
                       labelMap.put(fields.getSObjectField().getDescribe().getName(), fields.getSObjectField().getDescribe().getLabel());
                       if(String.valueOf(fields.getSObjectField().getDescribe().getType())=='DOUBLE'){
                           fieldType = 'number';
                       }else{ 
                           if(String.valueOf(fields.getSObjectField().getDescribe().getType())=='PICKLIST'){
                               getPickListValuesIntoMap(fields.getSObjectField().getDescribe().getName());
                           }
                           
                           fieldType=String.valueOf(fields.getSObjectField().getDescribe().getType());
                       }
                       typeMap.put(fields.getSObjectField().getDescribe().getName(),fieldType.toLowerCase());
                   }
            }
        }
        String lineQuery = 'SELECT ';
        for(String field :fieldList){
            lineQuery+= field+',';
        }
        lineQuery+= 'id FROM SBQQ__QuoteLine__c WHERE SBQQ__Quote__c =:quoteId';
        wrapAccount wrp=new wrapAccount();
        wrp.lineList = database.query(lineQuery);
        wrp.wrapLabelMap=labelMap;
        wrp.wrapTypeMap=typeMap;
        wrp.picklistValueMap = picklistValueMap;
        System.debug(wrp.picklistValueMap);
        return wrp;
    }
    
    public static void getPickListValuesIntoMap(String fieldApi){
       List<String> pickListValuesList= new List<String>();
        SObjectType type = Schema.getGlobalDescribe().get('SBQQ__QuoteLine__c');
        Schema.DescribeSObjectResult r1 = type.getDescribe();
        Map<String,Schema.SObjectField> fieldNameMap = r1.fields.getMap();
		Schema.DescribeFieldResult fieldResult = fieldNameMap.get(fieldApi).getDescribe();
		List<Schema.PicklistEntry> ple = fieldResult.getPicklistValues();
		for( Schema.PicklistEntry pickListVal : ple){
			pickListValuesList.add(pickListVal.getLabel());
		}     
		picklistValueMap.put(fieldApi, pickListValuesList);
    }
    
    @auraEnabled
    public static void updateQuoteLines(String jsonLineData){
        System.debug(jsonLineData);
        list<SBQQ__QuoteLine__c>quoteLinesList= (list<SBQQ__QuoteLine__c>)JSON.deserialize(jsonLineData, list<SBQQ__QuoteLine__c>.class); 
        System.debug(quoteLinesList);
        update quoteLinesList;
    }
    public class wrapAccount {
        @auraEnabled
        public map<string,string>wrapLabelMap=new map<string,string>();
        @auraEnabled
        public map<string,string>wrapTypeMap=new map<string,string>();
        @auraEnabled
        public List<SBQQ__QuoteLine__c> lineList = new List<SBQQ__QuoteLine__c>();
        @auraEnabled
        public map<String,List<String>> picklistValueMap = new map<String,List<String>>();
        
    }
    
}