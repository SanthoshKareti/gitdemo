public class DynamicOptionSelectionHandler {

    public String productDetails {get;set;}
    public Product2 prd {get;set;}
    public Product2 Ram {get;set;}
    public Product2 Processor {get;set;}
    public Product2 Memory {get;set;}
    public String RamId{get;set;}
    public String ProcessorId{get;set;}
    public String MemoryId{get;set;}
    
    public void getProductDetails(){
         prd = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 WHERE id = :productDetails];
        
    }
    
    
    public void createProductOption(){
        
        System.debug(RamId);
       
        Ram = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 Where Name =:RamId];
        Processor = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 Where Name =:ProcessorId];
        Memory = [SELECT Id,Name, (SELECT Name, SBQQ__TargetField__c From SBQQ__ConfigurationAttributes__r)
                       FROM Product2 Where Name =:MemoryId];
        RamId = Ram.id;
        ProcessorId = Processor.id;
        MemoryId = Memory.id;
        System.debug(RamId);
         System.debug(ProcessorId);
         System.debug(MemoryId);
        
    }

}