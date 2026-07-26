# Salesforce Lead Manager

Hands-on **Salesforce** project demonstrating Apex, Lightning Web Components (LWC), triggers, custom fields, and Salesforce DX project structure.

## Features

- Create Leads from an LWC form (`leadQuickCreate`)
- Apex service + controller layers (`LeadService`, `LeadController`)
- Priority score calculation based on email, phone, and company
- Before-insert/update trigger to normalize company names and default Lead Source
- Apex unit tests (`LeadServiceTest`)

## Tech Stack

- Salesforce DX
- Apex
- Lightning Web Components
- Custom Field on Lead (`Priority_Score__c`)
- Salesforce CLI (`sf`)

## Project Structure

```
force-app/main/default/
├── classes/
│   ├── LeadService.cls
│   ├── LeadController.cls
│   ├── LeadTriggerHandler.cls
│   └── LeadServiceTest.cls
├── triggers/
│   └── LeadTrigger.trigger
├── lwc/
│   └── leadQuickCreate/
└── objects/Lead/fields/
    └── Priority_Score__c.field-meta.xml
```

## Setup (Salesforce CLI)

1. Install [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli)
2. Authenticate a Dev Hub / org:

```bash
sf org login web --alias lead-dev
```

3. Create a scratch org (optional):

```bash
sf org create scratch --definition-file config/project-scratch-def.json --alias lead-scratch --set-default
```

4. Deploy source:

```bash
sf project deploy start --source-dir force-app
```

5. Run tests:

```bash
sf apex run test --class-names LeadServiceTest --result-format human --code-coverage --wait 10
```

6. Open org and add **Lead Quick Create** LWC to a Lightning App/Home page.

## Solution Summary

This solution shows practical Salesforce development skills:

- Apex classes with validation and scoring logic
- AuraEnabled methods for LWC integration
- Trigger handler pattern
- Custom metadata field on standard Lead object
- Unit tests for create/validation/query flows

## Author

Vivek Kumar · [GitHub](https://github.com/Viv3ksah)
