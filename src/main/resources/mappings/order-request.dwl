%dw 2.0
output application/json

---
{
    externalOrderReference: payload.orderId,
    account: payload.customer.customerId,
    accountName: payload.customer.name default "",
    orderLines: payload.items map (item) -> {
        productCode: item.sku,
        orderedQuantity: item.quantity,
        price: item.unitPrice
    },
    currencyCode: payload.currency default "USD",
    sourceSystem: "CEVA_ORDER_DEMO"
}
