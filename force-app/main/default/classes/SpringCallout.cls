public class SpringCallout {
    public static HTTPResponse springSOACallout(){
        //HTTP classes
        Http http = new HTTP();
        HttpRequest req=new HttpRequest();
        req.setEndpoint('https://postman-echo.com/get?foo1=bar1&foo2=bar2');
        req.setMethod('GET');
        
        HttpResponse res= http.send(req);
        
        //get the response
        if(res.getStatusCode()==200){
            system.debug('Data from the spring SOA:'+res.getBody());
        }else{
            system.debug('sorry, callout failed !!');
        }
         return res;
    }
}