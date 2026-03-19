public class ExternalConfigHandler {
    
    public String productDetails {get;set;}
    public Product2 prd {get;set;}
    public List<SBQQ__ProductFeature__c> fea {get;set;}
    
    public void getProductDetails(){
         prd = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 WHERE id = :productDetails];
        fea = [SELECT Name,SBQQ__ConfiguredSKU__c ,(SELECT SBQQ__OptionalSKU__r.Name, 
                                                    SBQQ__OptionalSKU__r.ProductCode, SBQQ__Quantity__c, SBQQ__Selected__c,
                                                    SBQQ__ComponentCode__c,SBQQ__ConfiguredSKU__c,
        SBQQ__OptionalSKU__c FROM SBQQ__ProductOptions__r) 
        FROM SBQQ__ProductFeature__c Where SBQQ__ConfiguredSKU__c =:productDetails ];
        
        System.debug(productDetails);
        System.debug(prd);
    }

}