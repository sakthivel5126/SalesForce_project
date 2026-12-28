import { LightningElement, wire } from 'lwc';
import getOrderStatusSummary from '@salesforce/apex/AgriOrderService.getOrderStatusSummary';

const COLUMNS = [
    { label: 'Order Status', fieldName: 'status', type: 'text' },
    { label: 'Total Orders', fieldName: 'totalOrders', type: 'number' },
    { label: 'Total Value', fieldName: 'totalValue', type: 'currency' }
];

export default class AgriOrderDashboard extends LightningElement {
    columns = COLUMNS;
    rows = [];

    @wire(getOrderStatusSummary)
    wiredSummary({ data }) {
        if (data) {
            this.rows = data.map((row) => ({
                status: row.status || 'Unknown',
                totalOrders: row.totalOrders || 0,
                totalValue: row.totalValue || 0
            }));
        }
    }
}
