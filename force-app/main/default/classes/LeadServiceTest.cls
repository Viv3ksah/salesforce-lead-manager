@IsTest
private class LeadServiceTest {
    @IsTest
    static void createLead_assignsPriorityScore() {
        LeadService.LeadInput input = new LeadService.LeadInput();
        input.firstName = 'Vivek';
        input.lastName = 'Kumar';
        input.company = 'Demo Corp';
        input.email = 'vivek@example.com';
        input.phone = '9876543210';
        input.source = 'Web';

        Test.startTest();
        Lead created = LeadService.createLead(input);
        Test.stopTest();

        System.assertNotEquals(null, created.Id, 'Lead Id should be generated');
        System.assertEquals(100, created.Priority_Score__c, 'Complete lead should score 100');
    }

    @IsTest
    static void createLead_requiresLastName() {
        LeadService.LeadInput input = new LeadService.LeadInput();
        input.company = 'Demo Corp';

        Boolean threw = false;
        try {
            LeadService.createLead(input);
        } catch (AuraHandledException ex) {
            threw = true;
        }
        System.assertEquals(true, threw, 'Missing last name should throw');
    }

    @IsTest
    static void getOpenLeads_returnsInsertedRecords() {
        LeadService.LeadInput input = new LeadService.LeadInput();
        input.lastName = 'Test';
        input.company = 'Acme';
        LeadService.createLead(input);

        Test.startTest();
        List<Lead> leads = LeadController.getOpenLeads(10);
        Test.stopTest();

        System.assertEquals(1, leads.size(), 'Should return one open lead');
    }
}
