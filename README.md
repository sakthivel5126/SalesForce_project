# Revolutionizing Agriculture with AgriEdge Or-Mange Ltd

> A Salesforce-driven Order Management System built to streamline agricultural product purchasing, inventory control, order approvals, payments, deliveries, and business analytics for **AgriEdge Or-Mange Ltd**.

---

## Project Overview

**AgriEdge Or-Mange Ltd** deals in agricultural and food products including **seeds, fertilizers, harvested crops, and processed food items**. Manual order handling across disconnected spreadsheets and registers led to duplicate customer records, stockouts/overstock, delayed approvals, and poor customer-service visibility.

The **AgriEdge Order Management System** unifies customers, products, inventory, orders, approvals, payments, and deliveries on a single cloud-based Salesforce CRM platform using custom objects, validation rules, formula fields, Flows, Approval Processes, Apex classes/triggers, role-based security, and real-time Reports & Dashboards.

---

## Objectives

- **Reduce Manual Order-Processing Errors:** Enforce data quality via required fields and validation rules.
- **Centralize Customer & Product Data:** Maintain unified records for farmers, customers, and agricultural SKUs.
- **Improve Inventory Visibility:** Track available stock and flag low-stock products before stockouts occur.
- **Automate Order Workflows:** Automate status transitions, manager approvals, task creation, and notifications.
- **Protect Business Data:** Enforce role-based access with Roles, Profiles, Permission Sets, Sharing Rules, and Field-Level Security.
- **Enable Data-Driven Decisions:** Provide real-time Reports and Dashboards for orders, stock levels, payments, and deliveries.

---

## User Roles & Personas

| Role | Responsibilities |
|------|------------------|
| **Customer / Farmer** | Browse products, submit orders, track order status, and access delivery updates. |
| **Order Executive** | Create/update orders, verify product availability, and coordinate with customers and inventory teams. |
| **Inventory Manager** | Monitor stock quantities, identify low-stock items, and maintain sufficient inventory. |
| **Manager** | Review and approve/reject applicable orders and monitor KPIs via Reports & Dashboards. |
| **Administrator** | Manage user accounts, roles, profiles, permission sets, sharing rules, and system configuration. |

---

## Solution Architecture

The application is structured across four integrated Salesforce layers:

1. **Presentation Layer:** Custom **AgriEdge Lightning App**, dedicated object tabs, page layouts, dynamic forms, and executive Reports & Dashboards.
2. **Automation Layer:** Validation Rules, Record-Triggered **Salesforce Flows**, **Approval Processes**, and **Apex Classes & Triggers** (with Apex Test Classes).
3. **Data Layer:** Six core custom objects and their relationships:
   - `Customer`
   - `Product`
   - `Inventory`
   - `Order`
   - `Payment`
   - `Delivery`
4. **Security Layer:** Organization-Wide Defaults (OWD), Role Hierarchy (`Sales Representative`, `Warehouse Manager`, `Finance Team`), Profiles, Permission Sets, Sharing Rules, and Field-Level Security.

### Order Lifecycle Data Flow

1. **Order Capture & Validation:** Customer/Order details are submitted and validated; customer and order records are stored.
2. **Inventory Verification:** Product stock availability is checked against `Product` and `Inventory` records.
3. **Manager Approval:** Applicable orders are routed through an Approval Process for manager sign-off or rejection.
4. **Payment & Delivery Tracking:** Approved orders are linked to `Payment` and `Delivery` records with status updates (`Pending`, `Approved`, `Processing`, `Delivered`, `Cancelled`).
5. **Analytics & Monitoring:** Operational data feeds Salesforce Reports and Dashboards for management review.

---

## Functional & Non-Functional Requirements

### Functional Requirements
- **FR-1 — Customer Management:** Centralized customer/farmer profiles with validation preventing incomplete or duplicate entries.
- **FR-2 — Product & Inventory Management:** Track product category, price, available quantity, reorder levels, and low-stock indicators.
- **FR-3 — Order Processing:** End-to-end order creation, validation, and automated status updates.
- **FR-4 — Order Approval:** Automated manager approval routing with status notifications.
- **FR-5 — Payment & Delivery Management:** Linked payment and delivery tracking per order.
- **FR-6 — Automated Order Management:** Automatic task generation, stock checks, and alerts on record creation/update.
- **FR-7 — Reporting & Dashboards:** Real-time tracking of order volume, status breakdown, inventory levels, and fulfillment.

### Non-Functional Requirements
- **Security:** Role-based access, Profiles, Permission Sets, Sharing Rules, and Field-Level Security.
- **Usability:** Centralized Lightning App navigation and tailored Page Layouts.
- **Performance & Scalability:** Cloud-native Salesforce architecture supporting growth in users, SKUs, and orders.
- **Reliability & Data Accuracy:** Validation rules, formula fields, and automated workflows.

---

## Agile Sprint Plan & Development Milestones

The project is planned across **6 Agile Sprints (13 User Stories / 49 Story Points)** and executed through **13 Salesforce Implementation Milestones**:

| Milestone | Scope |
|-----------|-------|
| **1. Developer Setup** | Provision Salesforce Developer Edition org (`developer.salesforce.com/signup`). |
| **2. Custom Objects** | Create `Customer`, `Product`, `Inventory`, `Order`, `Payment`, and `Delivery` objects. |
| **3. Custom Tabs** | Create dedicated navigation tabs for all core objects. |
| **4. Lightning App** | Configure the centralized AgriEdge Lightning App via App Manager. |
| **5–6. Fields & Picklists** | Add Text, Email, Date, Currency, Number, Relationship, Formula, and Picklist fields (`Order Status`, `Payment Status`, `Delivery Status`, `Product Category`). |
| **7–10. Data Security** | Configure Role Hierarchy, Profiles, Users, Permission Sets, OWD/Sharing Rules, and Field-Level Access. |
| **11. Apex & Testing** | Implement Apex Classes, Triggers, and Apex Test Classes for custom order/inventory logic. |
| **12. Flow Automation** | Build and activate Record-Triggered Flows for status updates, notifications, and record actions. |
| **13. Evaluation & Wrap-up** | Validate outcomes, operational efficiency, and future roadmap. |

---

## Future Enhancements

- **Customer Self-Service Portal** for online order submission and real-time tracking.
- **Automated Reorder Alerts** when inventory drops below threshold levels.
- **Mobile-Friendly Access** for field and warehouse staff.
- **AI-Assisted Demand Forecasting & Recommendations** for inventory planning and agricultural supply-chain optimization.

---

## Reconstructed Salesforce DX Metadata

> **Note**: The original repository contained only the project documentation (`Revolutionizing Agriculture with AgriEdge.docx`), demo video (`Project_Demo_Compressed.mp4`), and `README.md`. The Salesforce DX project under `force-app/` and `manifest/package.xml` was reconstructed from those verified documented requirements.

```mermaid
erDiagram
    AGRI_CUSTOMER__C ||--o{ AGRI_ORDER__C : "places"
    AGRI_PRODUCT__C ||--o{ AGRI_ORDER__C : "ordered in"
    AGRI_PRODUCT__C ||--o{ AGRI_INVENTORY__C : "tracked by"
    AGRI_ORDER__C ||--o{ AGRI_PAYMENT__C : "paid via"
    AGRI_ORDER__C ||--o{ AGRI_DELIVERY__C : "fulfilled by"
```

- **Custom Objects & Validation Rules**: `Agri_Customer__c`, `Agri_Product__c`, `Agri_Inventory__c` (`Non_Negative_Stock`), `Agri_Order__c` (`Positive_Order_Quantity`), `Agri_Payment__c`, `Agri_Delivery__c`.
- **Apex & Triggers (Bulk-Safe)**: `AgriOrderService.cls`, `AgriOrderTrigger.trigger`, `AgriOrderServiceTest.cls`.
- **Flow Automation**: `Agri_Order_Low_Stock_Notification.flow-meta.xml`.
- **Lightning Web Component**: `lwc/agriOrderDashboard`.
- **Permission Sets**: `AgriEdge_Order_Executive`, `AgriEdge_Inventory_Manager`.
- **Deployment Guide**: See [DEPLOYMENT.md](./DEPLOYMENT.md).

---

## Repository Contents

- [`Revolutionizing Agriculture with AgriEdge.docx`](./Revolutionizing%20Agriculture%20with%20AgriEdge.docx) — Full Salesforce CRM project documentation covering ideation, empathy mapping, customer journey, requirements, DFD, architecture, sprint backlog, and development milestones.
- `README.md` — Project overview and technical summary generated from the documentation.
