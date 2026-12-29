%dw 2.0
output application/json indent=true

fun toNumber(value) =
    if (value == null or value == "")
        null
    else
        value as Number

fun toBoolean(value) =
    if (value == null or value == "")
        null
    else
        upper(value as String) == "TRUE"

var root = payload.ItemMaster

---
{
    messageHeader: {
        senderId: root.senderID,
        receiverId: root.receiverID,
        documentId: root.documentID,
        transmissionId: root.transmissionID,
        transactionCount: toNumber(root.transactionCount),
        transactionIdentifier: root.transactionIdentifier
    },

    items: (root.*Item default []) map (item) -> {
        itemCode: item.ItemCode,
        company: item.Company,
        itemType: item.ItemType,
        baseUnit: item.BaseUnit,

        flags: {
            expirationFlag: toBoolean(item.ExpirationFlag),
            batchFlag: toBoolean(item.BatchFlag),
            serialNumberFlag: toBoolean(item.SerialNumFlag)
        },

        itemProperties: {
            property1: toNumber(item.ItemProperty1),
            property3: item.ItemProperty3
        },

        inventoryCost: toNumber(item.InventoryCost),

        deployDefinedData: {
            string1: item.DeployDefinedData.DDString1,
            string3: item.DeployDefinedData.DDString3,
            string5: item.DeployDefinedData.DDString5,
            number1: toNumber(item.DeployDefinedData.DDNumber1)
        },

        descriptions: (item.*Descriptions default []) map (description) -> {
            language: description.Language,
            description: trim(description.Description default "")
        },

        sites: (item.*Sites default []) map (site) -> {
            siteCode: site.SiteCode,
            activeFlag: toBoolean(site.ActiveFlag),
            deployDefinedData: {
                string1: site.DeployDefinedData.DDString1
            }
        },

        units: (item.*Units default []) map (unit) -> {
            unitCode: unit.UnitCode,
            unitQuantity: toNumber(unit.UnitQuantity),
            theoreticalWeight: toNumber(unit.TheoWeight),
            theoreticalVolume: toNumber(unit.TheoVolume),
            height: toNumber(unit.Height),
            width: toNumber(unit.Width),
            length: toNumber(unit.Length)
        },

        alternativeCodes: (item.*AlternativeCodes default []) map (alternative) -> {
            alternativeCode: alternative.AlternativeCode,
            unitCode: alternative.AltenartiveUnitCode,
            activeFlag: toBoolean(alternative.AltenartiveActiveFlag),
            codeType: alternative.AltenartiveCodeType
        },

        additionalAttributes: item.AdditionalAttributes
    }
}