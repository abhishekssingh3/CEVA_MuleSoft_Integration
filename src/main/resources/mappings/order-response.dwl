%dw 2.0
output application/json

---
{
    orderReference: vars.orderReference,
    downstreamOrderNumber: payload.orderNumber,
    status: payload.status,
    message: "Order submitted successfully",
    sourceSystem: "CEVA_ORDER_DEMO"
}