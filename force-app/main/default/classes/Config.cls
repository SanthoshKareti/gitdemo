public class Config {

    public Config(){
        prd = [SELECT Name, (SELECT Name, SBQQ__ConfiguredSKU__c FROM sbqq__Features__r
        ) FROM Product2 WHERE id = '01t5i0000026AiRAAU'];
        fea = [SELECT Name,SBQQ__ConfiguredSKU__c ,(SELECT SBQQ__OptionalSKU__r.Name,SBQQ__Quantity__c, SBQQ__Selected__c,
                                                    SBQQ__ComponentCode__c,SBQQ__ConfiguredSKU__c,
        SBQQ__OptionalSKU__c FROM SBQQ__ProductOptions__r) 
        FROM SBQQ__ProductFeature__c Where ID in :prd.sbqq__Features__r];
        
       
    }
    
    public pageReference saveRes(){
    update fea;
    return null;
    }
    
    public Product2 prd {get;set;}
    public List<SBQQ__ProductFeature__c> fea {get;set;}
    public List<SBQQ__ProductOption__c> op {get;set;}
    
    
    
}