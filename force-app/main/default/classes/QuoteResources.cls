@RestResource(urlMapping='/QuoterecAPI/*')
global class QuoteResources {
/*@HTTPGet
global static List<SBQQ__Quote__c> getQuoteDetails(){
RestRequest quoteRequest =  RestContext.request;
String QuoteRequestURI =  quoteRequest.requestURI;
String qid  =  Id.valueOf(QuoteRequestURI.substring(QuoteRequestURI.lastIndexOf('/')+1));
List<SBQQ__Quote__c> quotelist = [Select SBQQ__Account__c, SBQQ__Type__c, AccountIndustry__c,(Select 
                                      	SBQQ__Quantity__c FROM sbqq__LineItems__r)SBQQ__Opportunity2__c from
                                 SBQQ__Quote__c where SBQQ__Quote__c.Id =:  qid];
return quotelist;
}*/
    @HttpPost
    global static SaveResponse__c CreateContacts(){
        RestRequest request = RestContext.request;
        String requestBody = request.requestBody.toString();
        System.debug(requestBody);
        SaveResponse__c saveResp = New SaveResponse__c();
        saveResp.JsonResponse__c = requestBody;
        System.debug('called from ext');
        insert saveResp;
        
       
        
        return saveResp;
    }
}