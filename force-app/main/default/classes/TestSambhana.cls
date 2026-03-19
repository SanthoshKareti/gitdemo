public class TestSambhana {
    
    @future(callout=true)
    public static void testSambhana(String accId){
        
        Map<String, String> IdMap = New Map<String, String>();
        
        IdMap.put('id', accId);
        
        // Instantiate a new Http object
        Http h = new Http();
        
        // Instantiate a new HTTP request, specify the method (GET) as well as the endpoint
        HttpRequest req = new HttpRequest();
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint('callout:Dev2Callout');
        req.setMethod('POST');
        req.setBody(JSON.serialize(IdMap));
        
        // Send the request, and return a response
        HttpResponse res = h.send(req);
        System.debug(res.getBody());
        
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        System.debug(responseMap);
        
        //To convert string into a required datetime format
        String dateString = (String)responseMap.get('responseTime');
        dateString = dateString.replace('T', ' ').replace('Z', '');
        
        /*Pattern p = Pattern.compile('(\\d{4}-\\d{2}-\\d{2} \\d{2}:\\d{2}:\\d{2}\\.\\d{3})');
        Matcher m = p.matcher(dateString);
        
        if (m.find()) {
            dateString = m.group(1);
        }*/
        System.debug(dateString);
        
        
        
        Employees__c emp = New Employees__c(remarks__c = (String)responseMap.get('responseCode'), 
                                           Response_Time__c = dateTime.valueOf(dateString),
                                           lastName__c = (String)((Map<String, Object>)responseMap.get('requestPayload')).get('id'));
        System.debug(emp);
        insert emp;
        
        
    }
    
}