public class MapRef {
    public static void mapp(){
        map<id,SBQQ__Quote__c> linemap = new map<id,SBQQ__Quote__c>(
        [select id, ( select id, SBQQ__AdditionalDiscount__c, SBQQ__Discount__c from sbqq__LineItems__r)
        from SBQQ__Quote__c]);
        
        for(SBQQ__Quote__c qot : linemap.values()){
            system.debug(qot.sbqq__LineItems__r);
            system.debug(qot);
        }
    }

}