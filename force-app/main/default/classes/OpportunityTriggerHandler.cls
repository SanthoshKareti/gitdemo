public class OpportunityTriggerHandler {
    
    public static void updateCloseDate(){
        list<Holiday> holidayList = [SELECT Id, ActivityDate, Name FROM Holiday];
        set<Date> HolidaySet = New set<Date>();
        for(Holiday hl : holidayList){
            HolidaySet.add(hl.ActivityDate);
        }
        for(Opportunity opp : (List<Opportunity>)Trigger.New){
            
                if(HolidaySet.contains(opp.CloseDate)){
                    opp.addError('CloseDate','Closedate cannot be on a Holiday ');
                }
            }
        }
    
    public static void closedWonOpp(){
        for(Opportunity opp : (List<Opportunity>)Trigger.Old){
            if(opp.StageName == 'Closed Won'){
                opp.addError('StageName', 'Closed Won Opportunities cannot be deleted');
            }
        }
    }
    public static void closedWonChatter(){
        List<FeedItem> ChatterPostList = new List<FeedItem>();
        List<Collaborationgroup> chatterGroup = [SELECT id FROM CollaborationGroup
                                                WHERE Name = 'Leadership'];
        for(Opportunity opp : (List<Opportunity>)Trigger.new){
            if(opp.StageName == 'Closed Won' && chatterGroup.size()>0){
                FeedItem Item = New FeedItem();
                Item.Body = 'Ring the Bell :' +opp.Name+'worth' 
                              + opp.Amount+ 'has been Won';
                Item.LinkUrl = '/'+opp.Id;
                Item.ParentId = chatterGroup[0].id; 
                ChatterPostList.add(Item);
            }
        }
        try{
            insert ChatterPostList;
        }catch(DmlException ex){
            System.debug(ex.getMessage());
        }
        
    }
    

}