trigger NumberOfContactsOnAccountTrigger on Contact (after insert,after delete) {
    if(Trigger.isAfter && Trigger.isInsert){
        NumberOfContactsOnAccount.UpdateContactCountOnAccount(Trigger.new);
    }
    if(Trigger.isAfter && Trigger.isDelete){
        NumberOfContactsOnAccount.UpdateContactCountOnAccount(Trigger.old);
    }
}