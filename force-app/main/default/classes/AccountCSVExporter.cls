/**
 * Exports Account records to CSV with configurable fields.
 * Headers are field API names. Saved to Salesforce Files via ContentVersion. Update git
 * Use batch class for orgs with 10k+ Accounts.
 */
public with sharing class AccountCSVExporter {

    private static final List<String> ACCOUNT_FIELDS = new List<String>{
        'Id', 'Name', 'AccountNumber', 'Site', 'Industry', 'Type', 'Phone',
        'BillingStreet', 'BillingCity', 'BillingState', 'BillingPostalCode', 'BillingCountry',
        'CreatedDate'
    };

    private static final Integer QUERY_LIMIT = 10000;

    /**
     * Fetches Accounts, builds CSV, saves to ContentVersion.
     * @return ContentVersion Id for download URL construction, or null on failure
     */
    @AuraEnabled
    public static String createAccountCSV() {
        String query = 'SELECT ' + String.join(ACCOUNT_FIELDS, ', ') +
            ' FROM Account LIMIT ' + QUERY_LIMIT;
        List<Account> accounts = Database.query(query);

        String csvData = buildCSV(accounts);
        String title = 'AccountExport_' + DateTime.now().format('yyyy-MM-dd_HHmmss') + '.csv';
        title = title.replace(' ', '_');

        ContentVersion cv = new ContentVersion();
        cv.ContentLocation = 'S';
        cv.Title = title;
        cv.PathOnClient = title;
        cv.VersionData = Blob.valueOf(csvData);

        Database.SaveResult result = Database.insert(cv, false);
        if (result.isSuccess()) {
            return result.getId();
        }
        return null;
    }

    private static String buildCSV(List<Account> accounts) {
        // Header row: field API names
        List<String> headers = new List<String>();
        for (String field : ACCOUNT_FIELDS) {
            headers.add(escapeCSVCell(field));
        }
        String csvData = String.join(headers, ',') + '\n';

        // Data rows
        for (Account acc : accounts) {
            List<String> row = new List<String>();
            for (String field : ACCOUNT_FIELDS) {
                Object val = acc.get(field);
                String strVal = val == null ? '' : String.valueOf(val);
                row.add(escapeCSVCell(strVal));
            }
            csvData += String.join(row, ',') + '\n';
        }

        return csvData;
    }

    /**
     * Escapes a CSV cell per RFC 4180: wrap in quotes, double internal quotes.
     */
    private static String escapeCSVCell(String value) {
        if (value == null) {
            return '""';
        }
        String escaped = value.replace('"', '""');
        return '"' + escaped + '"';
    }
}