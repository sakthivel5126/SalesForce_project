public with sharing class AgriOrderService {
    public static void populateOrderTotals(List<Agri_Order__c> orders) {
        Set<Id> productIds = new Set<Id>();
        for (Agri_Order__c ord : orders) {
            if (ord.Product__c != null) {
                productIds.add(ord.Product__c);
            }
        }
        if (productIds.isEmpty()) {
            return;
        }
        Map<Id, Agri_Product__c> productsById = new Map<Id, Agri_Product__c>([
            SELECT Id, Unit_Price__c, Is_Active__c
            FROM Agri_Product__c
            WHERE Id IN :productIds
            WITH SECURITY_ENFORCED
        ]);
        for (Agri_Order__c ord : orders) {
            Agri_Product__c prod = productsById.get(ord.Product__c);
            if (prod == null || !prod.Is_Active__c) {
                ord.addError('Selected agricultural product is inactive or unavailable.');
                continue;
            }
            if (ord.Quantity__c == null || ord.Quantity__c <= 0) {
                ord.addError('Order quantity must be greater than zero.');
                continue;
            }
            ord.Total_Amount__c = prod.Unit_Price__c * ord.Quantity__c;
        }
    }

    public static void syncInventoryOnApproval(List<Agri_Order__c> newOrders, Map<Id, Agri_Order__c> oldMap) {
        Map<Id, Decimal> deltaByProduct = new Map<Id, Decimal>();
        List<Agri_Order__c> approvingOrders = new List<Agri_Order__c>();

        for (Agri_Order__c ord : newOrders) {
            String oldStatus = oldMap != null && oldMap.containsKey(ord.Id)
                ? oldMap.get(ord.Id).Order_Status__c
                : null;
            Boolean newlyApproved = ord.Order_Status__c == 'Approved' && oldStatus != 'Approved';
            Boolean cancelledAfterApproval = ord.Order_Status__c == 'Cancelled' && oldStatus == 'Approved';

            if (newlyApproved && ord.Product__c != null && ord.Quantity__c != null) {
                Decimal prev = deltaByProduct.containsKey(ord.Product__c) ? deltaByProduct.get(ord.Product__c) : 0;
                deltaByProduct.put(ord.Product__c, prev - ord.Quantity__c);
                approvingOrders.add(ord);
            } else if (cancelledAfterApproval && ord.Product__c != null && ord.Quantity__c != null) {
                Decimal prev = deltaByProduct.containsKey(ord.Product__c) ? deltaByProduct.get(ord.Product__c) : 0;
                deltaByProduct.put(ord.Product__c, prev + ord.Quantity__c);
            }
        }

        if (deltaByProduct.isEmpty()) {
            return;
        }

        Map<Id, Agri_Inventory__c> invByProduct = new Map<Id, Agri_Inventory__c>();
        for (Agri_Inventory__c inv : [
            SELECT Id, Product__c, Available_Quantity__c
            FROM Agri_Inventory__c
            WHERE Product__c IN :deltaByProduct.keySet()
            FOR UPDATE
        ]) {
            invByProduct.put(inv.Product__c, inv);
        }

        List<Agri_Inventory__c> updates = new List<Agri_Inventory__c>();
        for (Id productId : deltaByProduct.keySet()) {
            Agri_Inventory__c inv = invByProduct.get(productId);
            if (inv == null) {
                for (Agri_Order__c ord : approvingOrders) {
                    if (ord.Product__c == productId) {
                        ord.addError('No inventory record found for the selected product.');
                    }
                }
                continue;
            }
            Decimal nextQty = inv.Available_Quantity__c + deltaByProduct.get(productId);
            if (nextQty < 0) {
                for (Agri_Order__c ord : approvingOrders) {
                    if (ord.Product__c == productId) {
                        ord.addError('Insufficient inventory stock to approve this order.');
                    }
                }
                continue;
            }
            inv.Available_Quantity__c = nextQty;
            updates.add(inv);
        }

        if (!updates.isEmpty()) {
            update updates;
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<AggregateResult> getOrderStatusSummary() {
        return [
            SELECT Order_Status__c status, COUNT(Id) totalOrders, SUM(Total_Amount__c) totalValue
            FROM Agri_Order__c
            WITH SECURITY_ENFORCED
            GROUP BY Order_Status__c
        ];
    }
}
