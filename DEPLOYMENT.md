# Salesforce CLI Setup & Developer Org Deployment

> **Important**: Never deploy directly to a production Salesforce organization. Use a **Developer Edition** or **Scratch Org**.

## 1. Install Salesforce CLI (`sf`)
Download from https://developer.salesforce.com/tools/salesforcecli

## 2. Authorize a Developer Edition Org
```bash
sf org login web --alias agriedge-dev --instance-url https://login.salesforce.com
```

## 3. Deploy Metadata & Run Apex Tests
```bash
sf project deploy start --source-dir force-app --target-org agriedge-dev --test-level RunLocalTests
```

Or using `manifest/package.xml`:
```bash
sf project deploy start --manifest manifest/package.xml --target-org agriedge-dev --test-level RunLocalTests
```

## 4. Assign Permission Sets
```bash
sf org assign permset --name AgriEdge_Order_Executive --target-org agriedge-dev
sf org assign permset --name AgriEdge_Inventory_Manager --target-org agriedge-dev
```
