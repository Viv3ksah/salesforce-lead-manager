public with sharing class LeadTriggerHandler {
    public static void normalizeCompanyNames(List<Lead> leads) {
        for (Lead record : leads) {
            if (!String.isBlank(record.Company)) {
                record.Company = record.Company.trim();
            }
            if (String.isBlank(record.LeadSource)) {
                record.LeadSource = 'Web';
            }
        }
    }
}
