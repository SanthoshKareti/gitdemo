/**
 * Apex class to create CSV files from Account data.
 * Exports Account records and stores as ContentVersion (Files) in Salesforce.
 */
public with sharing class AccountCSVExport {

    private static final Integer DEFAULT_RECORD_LIMIT = 10000;
    private static final String CSV_FILE_PREFIX = 'Account_Export_';

    /**
     * Creates a CSV file from Account data and stores it in Salesforce Files.
     * @param recordLimit Optional limit for records to export (default 10000). Pass null from LWC for default.
     * @return Id of the created ContentVersion
     */
    @AuraEnabled
    public static Id createAccountCSVFile(Integer recordLimit) {
        if (recordLimit == null || recordLimit <= 0) {
            recordLimit = DEFAULT_RECORD_LIMIT;
        }
        String csvContent = buildAccountCSV(recordLimit);
        return saveCSVToFile(csvContent);
    }

    /**
     * Returns CSV content as a string for use in Lightning/Aura or other contexts.
     * @param recordLimit Optional limit (default 10000)
     * @return CSV string
     */
    @AuraEnabled(cacheable=false)
    public static String getAccountCSVContent(Integer recordLimit) {
        if (recordLimit == null || recordLimit <= 0) {
            recordLimit = DEFAULT_RECORD_LIMIT;
        }
        return buildAccountCSV(recordLimit);
    }

    /**
     * Builds CSV string from Account records.
     */
    private static String buildAccountCSV(Integer recordLimit) {
        List<Account> accounts = [
            SELECT Id, Name, AccountNumber, Type, Industry, Phone, Website,
                   BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry,
                   ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry,
                   Description, Site, CreatedDate
            FROM Account
            ORDER BY CreatedDate DESC
            LIMIT :recordLimit
        ];

        List<String> headers = new List<String>{
            'Id', 'Name', 'AccountNumber', 'Type', 'Industry', 'Phone', 'Website',
            'BillingStreet', 'BillingCity', 'BillingState', 'BillingPostalCode', 'BillingCountry',
            'ShippingStreet', 'ShippingCity', 'ShippingState', 'ShippingPostalCode', 'ShippingCountry',
            'Description', 'Site', 'CreatedDate'
        };
        String csv = String.join(escapeCSVValues(headers), ',') + '\n';

        for (Account acc : accounts) {
            List<String> row = new List<String>{
                escapeCSV(acc.Id),
                escapeCSV(acc.Name),
                escapeCSV(acc.AccountNumber),
                escapeCSV(acc.Type),
                escapeCSV(acc.Industry),
                escapeCSV(acc.Phone),
                escapeCSV(acc.Website),
                escapeCSV(acc.BillingStreet),
                escapeCSV(acc.BillingCity),
                escapeCSV(acc.BillingState),
                escapeCSV(acc.BillingPostalCode),
                escapeCSV(acc.BillingCountry),
                escapeCSV(acc.ShippingStreet),
                escapeCSV(acc.ShippingCity),
                escapeCSV(acc.ShippingState),
                escapeCSV(acc.ShippingPostalCode),
                escapeCSV(acc.ShippingCountry),
                escapeCSV(acc.Description),
                escapeCSV(acc.Site),
                acc.CreatedDate != null ? escapeCSV(String.valueOf(acc.CreatedDate)) : ''
            };
            csv += String.join(row, ',') + '\n';
        }
        return csv;
    }

    /**
     * Escapes a single value for CSV (handles commas, quotes, newlines).
     */
    private static String escapeCSV(String value) {
        if (value == null) {
            return '';
        }
        String s = String.valueOf(value);
        if (s.contains(',') || s.contains('"') || s.contains('\n') || s.contains('\r')) {
            s = '"' + s.replace('"', '""') + '"';
        }
        return s;
    }

    /**
     * Escapes a list of values for CSV.
     */
    private static List<String> escapeCSVValues(List<String> values) {
        List<String> escaped = new List<String>();
        for (String v : values) {
            escaped.add(escapeCSV(v));
        }
        return escaped;
    }

    /**
     * Saves CSV content to ContentVersion (Files).
     */
    private static Id saveCSVToFile(String csvContent) {
        String fileName = CSV_FILE_PREFIX + DateTime.now().format('yyyy-MM-dd_HHmmss') + '.csv';
        fileName = fileName.replace(' ', '_');

        ContentVersion cv = new ContentVersion();
        cv.ContentLocation = 'S';
        cv.Title = fileName;
        cv.PathOnClient = fileName;
        cv.VersionData = Blob.valueOf(csvContent);

        try {
            insert cv;
            return cv.Id;
        } catch (DmlException e) {
            System.debug(LoggingLevel.ERROR, 'AccountCSVExport: Failed to create CSV file - ' + e.getMessage());
            throw e;
        }
    }
}