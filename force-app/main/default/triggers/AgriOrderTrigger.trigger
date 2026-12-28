trigger AgriOrderTrigger on Agri_Order__c (before insert, before update, after insert, after update) {
    if (Trigger.isBefore) {
        AgriOrderService.populateOrderTotals(Trigger.new);
    }
    if (Trigger.isAfter) {
        AgriOrderService.syncInventoryOnApproval(Trigger.new, Trigger.oldMap);
    }
}
