trigger OpportunityTrigger on Opportunity (before insert, before update, after update,before Delete) {
    if(Trigger.isBefore){
        if(Trigger.isUpdate || Trigger.isInsert){
            OpportunityTriggerHandler.updateCloseDate();
        }else if(Trigger.isDelete){
            OpportunityTriggerHandler.closedWonOpp();
        }
    }
    if(Trigger.isafter && Trigger.isUpdate){
        OpportunityTriggerHandler.closedWonChatter();
    }

}