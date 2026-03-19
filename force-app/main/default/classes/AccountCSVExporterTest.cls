/**
 * Test class for AccountCSVExporter.
 */
@IsTest
private class AccountCSVExporterTest {

    @IsTest
    static void createAccountCSV_createsContentVersionWithHeadersAndData() {
        List<Account> accounts = new List<Account>{
            new Account(Name = 'Test Account 1', Industry = 'Technology'),
            new Account(Name = 'Test Account 2', AccountNumber = 'ACC-002', Site = 'HQ')
        };
        insert accounts;

        Test.startTest();
        String contentVersionId = AccountCSVExporter.createAccountCSV();
        Test.stopTest();

        System.assertNotEquals(null, contentVersionId, 'ContentVersion Id should be returned');

        ContentVersion cv = [
            SELECT Id, Title, VersionData
            FROM ContentVersion
            WHERE Id = :contentVersionId
            LIMIT 1
        ];

        System.assert(cv.Title.startsWith('AccountExport_'), 'Title should start with AccountExport_');
        System.assert(cv.Title.endsWith('.csv'), 'Title should end with .csv');

        String csvContent = cv.VersionData.toString();
        System.assert(csvContent.contains('"Id"'), 'CSV should contain Id header');
        System.assert(csvContent.contains('"Name"'), 'CSV should contain Name header');
        System.assert(csvContent.contains('"AccountNumber"'), 'CSV should contain AccountNumber header');
        System.assert(csvContent.contains('"Industry"'), 'CSV should contain Industry header');
        System.assert(csvContent.contains('Test Account 1'), 'CSV should contain first account name');
        System.assert(csvContent.contains('Test Account 2'), 'CSV should contain second account name');
    }

    @IsTest
    static void createAccountCSV_withNoAccounts_returnsContentVersionWithHeadersOnly() {
        Test.startTest();
        String contentVersionId = AccountCSVExporter.createAccountCSV();
        Test.stopTest();

        System.assertNotEquals(null, contentVersionId, 'ContentVersion Id should be returned even with no data');

        ContentVersion cv = [
            SELECT VersionData
            FROM ContentVersion
            WHERE Id = :contentVersionId
            LIMIT 1
        ];

        String csvContent = cv.VersionData.toString();
        System.assert(csvContent.contains('"Id",'), 'CSV should contain header row');
    }
}