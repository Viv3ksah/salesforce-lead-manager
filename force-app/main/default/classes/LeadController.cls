/**
 * AuraEnabled controller for Lightning Web Components.
 */
public with sharing class LeadController {
    @AuraEnabled
    public static Id createLead(
        String firstName,
        String lastName,
        String company,
        String email,
        String phone,
        String source
    ) {
        LeadService.LeadInput input = new LeadService.LeadInput();
        input.firstName = firstName;
        input.lastName = lastName;
        input.company = company;
        input.email = email;
        input.phone = phone;
        input.source = source;
        return LeadService.createLead(input).Id;
    }

    @AuraEnabled(cacheable=true)
    public static List<Lead> getOpenLeads(Integer recordLimit) {
        return LeadService.getOpenLeads(recordLimit);
    }
}
