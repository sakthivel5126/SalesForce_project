@isTest
private class AgriOrderServiceTest {
    @testSetup
    static void setupData() {
        Agri_Customer__c cust = new Agri_Customer__c(
            Name = 'Ramesh Farmer',
            Email__c = 'ramesh.farmer@example.com',
            Phone__c = '9876543210',
            Customer_Type__c = 'Farmer'
        );
        insert cust;

        Agri_Product__c prod = new Agri_Product__c(
            Name = 'Hybrid Paddy Seeds',
            SKU__c = 'SEED-001',
            Category__c = 'Seeds',
            Unit_Price__c = 250,
            Is_Active__c = true
        );
        insert prod;

        Agri_Inventory__c inv = new Agri_Inventory__c(
            Product__c = prod.Id,
            Available_Quantity__c = 500,
            Reorder_Level__c = 25
        );
        insert inv;
    }

    @isTest
    static void testBulkOrderTotalAndApprovalStockSync() {
        Agri_Customer__c cust = [SELECT Id FROM Agri_Customer__c LIMIT 1];
        Agri_Product__c prod = [SELECT Id FROM Agri_Product__c LIMIT 1];

        List<Agri_Order__c> bulkOrders = new List<Agri_Order__c>();
        for (Integer i = 0; i < 200; i++) {
            bulkOrders.add(new Agri_Order__c(
                Customer__c = cust.Id,
                Product__c = prod.Id,
                Quantity__c = 2,
                Order_Status__c = 'Pending'
            ));
        }

        Test.startTest();
        insert bulkOrders;

        List<Agri_Order__c> inserted = [SELECT Total_Amount__c, Order_Status__c FROM Agri_Order__c];
        System.assertEquals(200, inserted.size());
        System.assertEquals(500, inserted[0].Total_Amount__c);

        for (Agri_Order__c ord : inserted) {
            ord.Order_Status__c = 'Approved';
        }
        update inserted;
        Test.stopTest();

        Agri_Inventory__c invAfter = [SELECT Available_Quantity__c FROM Agri_Inventory__c WHERE Product__c = :prod.Id LIMIT 1];
        System.assertEquals(100, invAfter.Available_Quantity__c, '500 - (200 * 2) = 100 remaining');
        System.assertEquals(1, AgriOrderService.getOrderStatusSummary().size());
    }

    @isTest
    static void testInsufficientStockBlocksApproval() {
        Agri_Customer__c cust = [SELECT Id FROM Agri_Customer__c LIMIT 1];
        Agri_Product__c prod = [SELECT Id FROM Agri_Product__c LIMIT 1];

        Agri_Order__c tooBig = new Agri_Order__c(
            Customer__c = cust.Id,
            Product__c = prod.Id,
            Quantity__c = 999,
            Order_Status__c = 'Pending'
        );
        insert tooBig;

        tooBig.Order_Status__c = 'Approved';
        Database.SaveResult sr = Database.update(tooBig, false);
        System.assert(!sr.isSuccess(), 'Order exceeding available stock must fail approval.');
    }
}
