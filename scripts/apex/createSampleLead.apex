LeadService.LeadInput input = new LeadService.LeadInput();
input.firstName = 'Ananya';
input.lastName = 'Sharma';
input.company = 'Tarot Insights';
input.email = 'ananya@example.com';
input.phone = '9999999999';
input.source = 'Web';

Lead created = LeadService.createLead(input);
System.debug('Created Lead Id: ' + created.Id + ', Score: ' + created.Priority_Score__c);
