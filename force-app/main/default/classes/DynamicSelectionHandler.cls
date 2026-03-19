public class DynamicSelectionHandler {
    public String productDetails {get;set;}
    public Product2 prd {get;set;}
    public String pName{get;set;}
    public String pCode{get;set;}
    public Integer unitPrice{get;set;}
    Public String optionId{get;set;}
    public Integer quantity{get;set;}
    public Boolean selected{get;set;}
    
    
    /*public void getProductDetails(){
         prd = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 Name =:pName];
    }*/
    public void createProductOption(){
        /*Product2 pro = New Product2();
        pro.Name = pName;
        pro.ProductCode = pCode;
        pro.SBQQ__ConfigurationType__c = 'Allowed';
        pro.SBQQ__ConfigurationEvent__c = 'Always';
        pro.IsActive = True;
        insert pro;
        System.debug(pro);
        PricebookEntry entry = New PricebookEntry();
        entry.Product2Id = pro.Id;
        entry.Pricebook2Id = '01s5i000007O06nAAC';
        entry.UnitPrice = unitPrice;
        insert entry;
        System.debug(entry);*/
        prd = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 Where Name =:pName];
        optionId = prd.id;
        System.debug(optionId);
        
    }

}