/**
 * Service layer for Lead business logic.
 * Demonstrates Apex OOP patterns used in Salesforce development.
 */
public with sharing class LeadService {
    public class LeadInput {
        @AuraEnabled public String firstName { get; set; }
        @AuraEnabled public String lastName { get; set; }
        @AuraEnabled public String company { get; set; }
        @AuraEnabled public String email { get; set; }
        @AuraEnabled public String phone { get; set; }
        @AuraEnabled public String source { get; set; }
    }

    public static Lead createLead(LeadInput input) {
        validate(input);

        Lead record = new Lead(
            FirstName = input.firstName,
            LastName = input.lastName,
            Company = input.company,
            Email = input.email,
            Phone = input.phone,
            LeadSource = String.isBlank(input.source) ? 'Web' : input.source,
            Status = 'Open - Not Contacted',
            Priority_Score__c = calculatePriorityScore(input)
        );

        insert record;
        return record;
    }

    public static List<Lead> getOpenLeads(Integer recordLimit) {
        Integer safeLimit = (recordLimit == null || recordLimit <= 0) ? 20 : Math.min(recordLimit, 100);
        return [
            SELECT Id, Name, Company, Email, Status, LeadSource, Priority_Score__c, CreatedDate
            FROM Lead
            WHERE IsConverted = false
            ORDER BY Priority_Score__c DESC, CreatedDate DESC
            LIMIT :safeLimit
        ];
    }

    public static Decimal calculatePriorityScore(LeadInput input) {
        Decimal score = 50;

        if (!String.isBlank(input.email) && input.email.contains('@')) {
            score += 20;
        }
        if (!String.isBlank(input.phone)) {
            score += 15;
        }
        if (!String.isBlank(input.company) && input.company.length() > 3) {
            score += 15;
        }

        return score;
    }

    private static void validate(LeadInput input) {
        if (input == null) {
            throw new AuraHandledException('Lead input is required.');
        }
        if (String.isBlank(input.lastName)) {
            throw new AuraHandledException('Last Name is required.');
        }
        if (String.isBlank(input.company)) {
            throw new AuraHandledException('Company is required.');
        }
    }
}
