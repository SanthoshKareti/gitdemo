trigger AccountTrigger on Account (before update, after update) {
    
    
    /*for(Account acc :trigger.New){
        TestSambhana.testSambhana(acc.Id);
    }*/ 
    
    if (Trigger.isBefore && Trigger.isUpdate) {
        System.debug('--- BEFORE UPDATE ---');

        for (Account acc : Trigger.new) {
            // Change the name in memory
            acc.Name = acc.Name + ' - BEFORE';

            // Query the same record from DB
            Account dbAcc = [
                SELECT Name
                FROM Account
                WHERE Id = :acc.Id
                LIMIT 1
            ];

            System.debug('Trigger.new Name (before): ' + acc.Name);
            System.debug('SOQL Name (before): ' + dbAcc.Name);
        }
    }

    if (Trigger.isAfter && Trigger.isUpdate) {
        System.debug('--- AFTER UPDATE ---');

        for (Account acc : Trigger.new) {

            // Query the same record from DB
            Account dbAcc = [
                SELECT Name
                FROM Account
                WHERE Id = :acc.Id
                LIMIT 1
            ];

            System.debug('Trigger.new Name (after): ' + acc.Name);
            System.debug('SOQL Name (after): ' + dbAcc.Name);
        }
    }
    
}