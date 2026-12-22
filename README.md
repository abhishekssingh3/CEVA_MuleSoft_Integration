# CEVA MuleSoft Order Integration Demo

## 1. Overview

This project is a synthetic MuleSoft REST-to-REST order integration created as a representative source application for the CEVA AI-assisted integration migration Proof of Concept (POC).

The demonstration represents a typical integration pattern in which an inbound order request is received, validated, transformed using DataWeave, submitted to a downstream REST API and acknowledged to the original caller.

The application is designed to provide representative MuleSoft source artefacts for migration assessment and transformation into SEEBURGER iPaaS integration artefacts.

**Important:** This is a technical demonstration using synthetic data and a mock downstream service. It is not a CEVA production integration and does not connect to CEVA ERP, WMS, TMS or other enterprise systems.

## 2. Business Scenario

An upstream application submits an order through a REST API.

The MuleSoft application:

1. Receives the order through an HTTP Listener.
2. Performs basic mandatory-field validation.
3. Preserves the original order reference.
4. Transforms the inbound order into the downstream order structure using DataWeave.
5. Sends the transformed order to a mock downstream REST endpoint.
6. Receives the downstream acknowledgement.
7. Transforms the acknowledgement into a standard response.
8. Returns the response to the original caller.

## 3. Integration Architecture

```text
Upstream Order Application
          |
          | POST /orders
          v
MuleSoft HTTP Listener
          |
          v
Order Validation
          |
          v
DataWeave Request Mapping
          |
          v
HTTP Request Connector
          |
          | POST /mock/orders
          v
Mock Downstream Order API
          |
          v
Downstream Acknowledgement
          |
          v
DataWeave Response Mapping
          |
          v
HTTP Response to Caller
```

The inbound and mock downstream endpoints are hosted by the same Mule application for demonstration purposes.

## 4. Technology Stack

| Component | Technology |
|---|---|
| Integration platform | MuleSoft Anypoint Platform |
| Runtime baseline | Mule Runtime 4.8.0 |
| Java baseline | Java 17 |
| Build tool | Maven |
| Application implementation | Mule XML |
| Transformation language | DataWeave 2.0 |
| Inbound protocol | HTTP/REST |
| Outbound protocol | HTTP/REST |
| API contract | OpenAPI 3.0.3 |
| Logging | Log4j2 |
| Test framework | MUnit – planned configuration |

## 5. Project Structure

```text
CEVA_MuleSoft_Order_Integration/
|
|-- pom.xml
|-- mule-artifact.json
|-- README.md
|-- SAMPLE_ORIGIN.md
|
|-- src/
    |
    |-- main/
    |   |
    |   |-- mule/
    |   |   |-- order-api.xml
    |   |
    |   |-- resources/
    |       |
    |       |-- config.yaml
    |       |-- log4j2.xml
    |       |
    |       |-- api/
    |       |   |-- order-api.yaml
    |       |
    |       |-- mappings/
    |           |-- order-request.dwl
    |           |-- order-response.dwl
    |           |-- validate-order.dwl
    |
    |-- test/
        |
        |-- resources/
            |-- input-order.json
            |-- expected-downstream-order.json
            |-- mock-downstream-response.json
            |-- invalid-order.json
            |--missing-sku.json
```

## 6. API Details

### 6.1 Inbound Order API

| Property | Value |
|---|---|
| HTTP method | POST |
| Resource path | /orders |
| Local URL | http://localhost:9090/orders |
| Content type | application/json |
| Success response | HTTP 200 |
| Validation failure | HTTP 400 |
| Integration failure | HTTP 500 |

### 6.2 Mock Downstream API

| Property | Value |
|---|---|
| HTTP method | POST |
| Resource path | /mock/orders |
| Local URL | http://localhost:9090/mock/orders |
| Content type | application/json |

The mock endpoint simulates successful downstream order acceptance. It does not persist orders in a database or connect to a real enterprise application.

## 7. Sample Inbound Request

```json
{
  "orderId": "CEVA-ORD-1001",
  "customer": {
    "customerId": "CUST-100",
    "name": "ABC Logistics"
  },
  "items": [
    {
      "sku": "SKU-001",
      "quantity": 10,
      "unitPrice": 25.50
    },
    {
      "sku": "SKU-002",
      "quantity": 5,
      "unitPrice": 40.00
    }
  ],
  "currency": "USD"
}
```

## 8. Data Transformation

The request mapping is implemented in:

`src/main/resources/mappings/order-request.dwl`

It converts the inbound order into the downstream structure.

Example:

| Inbound field | Downstream field |
|---|---|
| orderId | externalOrderReference |
| customer.customerId | account |
| customer.name | accountName |
| items[].sku | orderLines[].productCode |
| items[].quantity | orderLines[].orderedQuantity |
| items[].unitPrice | orderLines[].price |
| currency | currencyCode |

The response mapping is implemented in:

`src/main/resources/mappings/order-response.dwl`

It converts the downstream acknowledgement into the standard response returned to the caller.

## 9. Configuration

Application configuration is maintained in:

`src/main/resources/config.yaml`

The local demonstration uses:

- Inbound listener host: 0.0.0.0
- Inbound listener port: 9090
- Downstream host: localhost
- Downstream port: 9090
- Downstream path: /mock/orders

The Mule application must load this configuration using its configuration-properties declaration.

Do not add production credentials or real CEVA endpoint details to this demonstration.

## 10. Error Handling

The current implementation includes basic order validation and a global integration error handler.

| Scenario | Expected behaviour |
|---|---|
| Valid order | Submit to downstream mock API |
| Missing order ID | HTTP 400 |
| Missing customer ID | HTTP 400 |
| Empty items array | HTTP 400 |
| Unexpected integration error | HTTP 500 |

These behaviours must be verified through runtime execution and automated tests before the application is treated as validated.

## 11. Build and Execution

### Prerequisites

- Anypoint Studio compatible with Mule Runtime 4.8.0
- Java 17
- Maven
- Access to the required MuleSoft Maven repositories
- HTTP port 9090 available

### Build

From the project root:

```bash
mvn clean package
```

### Run

Import the project into Anypoint Studio as an existing Mule project and run it using the configured Mule Runtime.

The application should expose its inbound API at:

`http://localhost:9090/orders`

### Submit a sample order

```bash
curl -X POST http://localhost:9090/orders \
  -H "Content-Type: application/json" \
  -d @src/test/resources/input-order.json
```

Expected success response:

```json
{
  "orderReference": "CEVA-ORD-1001",
  "downstreamOrderNumber": "SO-CEVA-ORD-1001",
  "status": "ACCEPTED",
  "message": "Order submitted successfully",
  "sourceSystem": "CEVA_ORDER_DEMO"
}
```

### Test invalid order

```bash
curl -X POST http://localhost:9090/orders \
  -H "Content-Type: application/json" \
  -d @src/test/resources/invalid-order.json
```

Expected HTTP status: 400.

## 12. Migration POC Relevance

This application contains representative source artefacts for evaluating AI-assisted integration migration.

| Source artefact | Migration assessment purpose |
|---|---|
| order-api.xml | Flow orchestration and connector configuration |
| order-request.dwl | Source-to-target transformation logic |
| order-response.dwl | Response transformation |
| config.yaml | Environment and endpoint configuration |
| order-api.yaml | API contract and schema |
| Error handler | Error propagation and response behaviour |
| Test payloads | Functional parity and regression validation |
| pom.xml | Connector and application dependencies |
| mule-artifact.json | Runtime compatibility metadata |

The migration assessment should determine how these source constructs can be represented in a canonical integration model and translated into executable SEEBURGER artefacts.

OpenAPI import alone is not sufficient to reproduce the complete Mule integration.

## 13. Current Scope Limitations

The demonstration currently excludes:

- Real CEVA ERP, WMS or TMS connectivity.
- Database persistence.
- EDI, AS2 and B2B messaging.
- Message queues and event streaming.
- Batch processing.
- Production authentication and authorisation.
- Production-grade retry and dead-letter handling.
- Production secrets management.
- High availability and performance testing.

These capabilities should only be introduced if agreed as additional POC scope.

## 14. Validation Status

This project is a working demonstration under development.

The Maven build, Mule runtime deployment, API behaviour and automated tests must be validated in Anypoint Studio or an equivalent Mule runtime environment.

Do not treat expected responses documented here as evidence of successful runtime testing until the corresponding tests have passed.

## 15. Disclaimer

This project is a synthetic technical demonstration for integration migration assessment.

It is not an official CEVA production integration, does not contain CEVA proprietary integration specifications and does not imply that the target SEEBURGER implementation has been generated or validated.
