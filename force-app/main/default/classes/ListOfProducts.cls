public with sharing class ListOfProducts {
    public ListOfProducts() {

    }
    @auraEnabled(cacheable = true)
    public static list<Product2> proList(){
        return [SELECT id,picture_image__c,name,ProductCode,price__c, picture_url__c FROM Product2 WHERE picture_url__c !=null];
    }
}