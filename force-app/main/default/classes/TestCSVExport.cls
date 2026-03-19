public class TestCSVExport {
    
     @AuraEnabled
    public static void createCSVFile(){
        List<Account> accList = [SELECT Id, Name, AccountNumber, Site FROM Account];
        List<String> csvHeaders = New List<String>{'"'+ '<b>Account Name<\b>' + '"', '"' + '<b>Account Number<\b>' + '"', '"' + '<b>Site<\b>' + '"'};
            String csvData = String.join(csvHeaders, ',') + '\n';
        for(Account acc :accList){
            List<String> dataRow = New List<String>();
            dataRow.add('"' + acc.Name + '"');
            dataRow.add('"' + acc.AccountNumber + '"');
            dataRow.add('"' + acc.Site + '"');
            String rowData = String.join(dataRow, ',') +'\n';
            csvData += rowData;
        }
        System.debug(csvData);
        String title = 'SageExport' + DateTime.now();
        title = title.replace(' ', '_');
        title += '.csv';
        
        ContentVersion cv = new ContentVersion();
        cv.ContentLocation = 'S'; //denotes it resides on Salesforce
        cv.Title = title; //title of the file
        cv.PathOnClient = title; // full path within Salesforce this can just be the name of file to be in the library
        cv.VersionData = Blob.valueOf(csvData); //file data
        Database.SaveResult result = Database.insert (cv, true);
        if(result.isSuccess()){
            System.debug(result.getId());
            ContentVersion cvResult = [SELECT Id, ContentDocumentId FROM ContentVersion WHERE Id = :result.getId() LIMIT 1];
            ContentWorkspace ws = [SELECT Id, RootContentFolderId FROM ContentWorkspace WHERE Name = 'Sage Reports' LIMIT 1];
            
            ContentDocumentLink cdl = new ContentDocumentLink();
            cdl.ContentDocumentId = cvResult.ContentDocumentId;
            cdl.ShareType = 'I';
            cdl.Visibility = 'AllUsers';
            cdl.LinkedEntityId = ws.Id;
            insert cdl;
        }
        System.debug(cv);
    }
}