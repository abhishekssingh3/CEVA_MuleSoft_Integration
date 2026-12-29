%dw 2.0
output application/json indent=true

---
{
    orderReference: payload.OrderId,
    customerId: payload.CustomerId,
    businessUnit: payload.ExternalBusinessUnit,
    currency: payload.CurrencyCode,
    orderStatus: payload.MaxFulfillmentStatusId,
    isCancelled: payload.IsCancelled,
    createdTimestamp: payload.CreatedTimestamp,
    updatedTimestamp: payload.UpdatedTimestamp,

    deliveryAddress:
        if (!isEmpty(payload.OrderLine default []))
            {
                firstName: payload.OrderLine[0].ShipToAddress.Address.FirstName,
                email: payload.OrderLine[0].ShipToAddress.Address.Email,
                phone: payload.OrderLine[0].ShipToAddress.Address.Phone,
                addressLine1: payload.OrderLine[0].ShipToAddress.Address.Address1,
                city: payload.OrderLine[0].ShipToAddress.Address.City,
                postalCode: payload.OrderLine[0].ShipToAddress.Address.PostalCode,
                country: payload.OrderLine[0].ShipToAddress.Address.Country
            }
        else
            null,

    orderSummary: {
        totalLines: sizeOf(payload.OrderLine default []),
        totalQuantity: sum((payload.OrderLine default []) map $.Quantity),
        totalLineValue: sum(
            (payload.OrderLine default []) map
                (($.LineProcessInfo.Price default 0) * ($.Quantity default 0))
        )
    },

    orderLines: (payload.OrderLine default []) map (line) -> {
        orderLineId: line.OrderLineId,
        itemId: line.ItemId,
        itemDescription: trim(line.ItemDescription default ""),
        quantity: line.Quantity,
        unitOfMeasure: line.UOM,
        fulfillmentStatus: line.FulfillmentStatus,
        physicalOrigin: line.PhysicalOriginId,
        estimatedDeliveryDate: line.EstimatedDeliveryDate,
        unitPrice: line.LineProcessInfo.Price default 0,

        allocations: (line.Allocation default []) map (allocation) -> {
            carrier: allocation.CarrierCode,
            allocatedQuantity: allocation.Quantity,
            allocationStatus: allocation.Status.StatusId,
            expectedDeliveryDate: allocation.EarliestDeliveryDate
        },

        quantityDetails: (line.QuantityDetail default []) map (detail) -> {
            quantityDetailId: detail.QuantityDetailId,
            quantity: detail.Quantity,
            statusId: detail.StatusId
        }
    }
}