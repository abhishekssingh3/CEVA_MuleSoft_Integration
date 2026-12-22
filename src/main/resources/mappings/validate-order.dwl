%dw 2.0
output application/java

var order = payload
var customer = order.customer default {}
var items = order.items default []

var invalidHeader =
    isEmpty(order.orderId default "") or
    isEmpty(customer.customerId default "")

var invalidItemsType =
    not (items is Array)

var invalidItemsEmpty =
    if (items is Array) isEmpty(items) else true

var invalidSku =
    if (items is Array)
        !isEmpty(
            items filter ((item) -> not (item.sku?))
        )
    else
        true

var invalidQuantity =
    if (items is Array)
        !isEmpty(
            items filter ((item) -> (item.quantity default 0) < 1)
        )
    else
        true

var invalidPrice =
    if (items is Array)
        !isEmpty(
            items filter ((item) ->
                item.unitPrice == null or item.unitPrice < 0
            )
        )
    else
        true

---
invalidHeader or
invalidItemsType or
invalidItemsEmpty or
invalidSku or
invalidQuantity or
invalidPrice