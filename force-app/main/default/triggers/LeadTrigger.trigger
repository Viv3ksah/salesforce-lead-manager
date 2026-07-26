trigger LeadTrigger on Lead (before insert, before update) {
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            LeadTriggerHandler.normalizeCompanyNames(Trigger.new);
        }
    }
}
