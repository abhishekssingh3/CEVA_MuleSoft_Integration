# CEVA MuleSoft Order Integration – Migration POC

## 1. Overview

This repository contains a representative MuleSoft REST-to-REST order integration developed as a technical demonstration for the **CEVA AI-Assisted Integration Migration Proof of Concept (POC)**.

The application demonstrates a typical enterprise integration pattern in which an inbound order request is received, validated, transformed using DataWeave, submitted to a downstream REST API and acknowledged to the original caller.

The purpose of this implementation is to provide a structured MuleSoft source application and its associated technical artefacts for integration assessment, migration analysis and potential transformation into executable SEEBURGER iPaaS integration artefacts.

The demonstration includes:

- MuleSoft application flows and orchestration.
- REST API implementation and OpenAPI specification.
- DataWeave request and response transformations.
- Input validation and error handling.
- HTTP-based downstream communication.
- Application configuration and logging.
- MUnit test artefacts and sample test payloads.
- Maven build and application dependency configuration.

**Important:** This is a synthetic technical demonstration using sample data and a mock downstream service. It is not a CEVA production integration and does not connect to CEVA ERP, WMS, TMS or any other enterprise system.

## 2. Business Scenario

An upstream application submits an order through a REST API.

The MuleSoft application performs the following processing:

1. Receives the incoming order through an HTTP Listener.
2. Validates mandatory order and customer information.
3. Preserves the original order reference.
4. Transforms the inbound order into the downstream order structure using DataWeave.
5. Sends the transformed order to a mock downstream REST endpoint.
6. Receives the downstream acknowledgement.
7. Transforms the acknowledgement into a standard response.
8. Returns the response to the original caller.

The scenario represents a common enterprise integration pattern involving API-based communication, data transformation, orchestration and error handling.

## 3. Integration Architecture

The logical integration flow is illustrated below:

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

This approach keeps the POC self-contained and allows the integration flow to be demonstrated without requiring connectivity to external enterprise applications.

## 4. Technology Stack

| Component | Technology |
|---|---|
| Integration platform | MuleSoft Anypoint Platform |
| Runtime baseline | Mule Runtime 4.8.0 |
| Java baseline | Java 17 |
| Build tool | Apache Maven |
| Application implementation | Mule XML |
| Transformation language | DataWeave 2.0 |
| Inbound protocol | HTTP/REST |
| Outbound protocol | HTTP/REST |
| API contract | OpenAPI 3.0.3 |
| Logging | Log4j2 |
| Automated testing framework | MUnit |

## 5. Repository Structure

The repository is organised to separate application implementation, API specifications, transformation logic, configuration and test artefacts.

```text
CEVA_MuleSoft_Integration/
|
|-- pom.xml
|-- mule-artifact.json
|-- README.md
|-- LICENSE
|-- SAMPLE_ORIGIN.md
|-- .gitignore
|
|-- .classpath
|-- .project
|-- .settings/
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
        |-- munit/
        |   |-- order-processing-test.xml
        |
        |-- resources/
            |-- expected-downstream-order.json
            |-- input-order.json
            |-- invalid-order.json
            |-- missing-sku.json
            |-- mock-downstream-response.json
```

### Key application artefacts

| Artefact | Description |
|---|---|
| `order-api.xml` | Main Mule application flows and integration orchestration |
| `order-api.yaml` | OpenAPI specification for the REST API |
| `order-request.dwl` | Transformation of inbound order data |
| `order-response.dwl` | Transformation of downstream acknowledgement |
| `validate-order.dwl` | Order validation logic |
| `config.yaml` | Application endpoint and environment configuration |
| `log4j2.xml` | Logging configuration |
| `order-processing-test.xml` | MUnit test suite |
| `pom.xml` | Maven dependencies and build configuration |
| `mule-artifact.json` | Mule application runtime metadata |

## 6. API Details

### 6.1 Inbound Order API

| Property | Value |
|---|---|
| HTTP method | POST |
| Resource path | `/orders` |
| Local URL | `http://localhost:9090/orders` |
| Content type | `application/json` |
| Success response | HTTP 200 |
| Validation failure | HTTP 400 |
| Integration failure | HTTP 500 |

### 6.2 Mock Downstream API

| Property | Value |
|---|---|
| HTTP method | POST |
| Resource path | `/mock/orders` |
| Local URL | `http://localhost:9090/mock/orders` |
| Content type | `application/json` |

The mock endpoint simulates successful downstream order acceptance.

It does not persist orders in a database or connect to a real enterprise application.

## 7. Sample Inbound Request

The following sample payload represents an order submitted by an upstream application:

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

A corresponding sample request is available in:

`src/test/resources/input-order.json`

## 8. Data Transformation

The application uses DataWeave 2.0 to transform the incoming order into the downstream order structure.

### 8.1 Request Transformation

Implementation:

`src/main/resources/mappings/order-request.dwl`

The mapping converts the source order fields into the target downstream representation.

| Inbound field | Downstream field |
|---|---|
| `orderId` | `externalOrderReference` |
| `customer.customerId` | `account` |
| `customer.name` | `accountName` |
| `items[].sku` | `orderLines[].productCode` |
| `items[].quantity` | `orderLines[].orderedQuantity` |
| `items[].unitPrice` | `orderLines[].price` |
| `currency` | `currencyCode` |

### 8.2 Response Transformation

Implementation:

`src/main/resources/mappings/order-response.dwl`

This transformation converts the downstream acknowledgement into the standard response returned to the original caller.

### 8.3 Validation Transformation

Implementation:

`src/main/resources/mappings/validate-order.dwl`

The validation logic checks mandatory order information and identifies invalid or incomplete order requests before downstream submission.

## 9. Configuration

Application configuration is maintained in:

`src/main/resources/config.yaml`

The local demonstration uses the following configuration:

| Configuration | Value |
|---|---|
| Inbound listener host | `0.0.0.0` |
| Inbound listener port | `9090` |
| Downstream host | `localhost` |
| Downstream port | `9090` |
| Downstream path | `/mock/orders` |

The Mule application loads the configuration through its configuration-properties declaration.

The demonstration does not contain production credentials, real CEVA endpoint details or enterprise connection information.

## 10. Error Handling

The application implements basic order validation and a global integration error handler.

| Scenario | Expected behaviour |
|---|---|
| Valid order | Submit order to downstream mock API |
| Missing order ID | HTTP 400 |
| Missing customer ID | HTTP 400 |
| Empty items array | HTTP 400 |
| Missing SKU | Validation failure |
| Unexpected integration error | HTTP 500 |

The error-handling approach demonstrates how validation failures and unexpected integration exceptions can be managed and communicated to the calling application.

## 11. Build and Execution

### 11.1 Prerequisites

The following software and access are required:

- Anypoint Studio compatible with Mule Runtime 4.8.0.
- Java 17.
- Apache Maven.
- Access to the required MuleSoft Maven repositories.
- HTTP port 9090 available locally.

### 11.2 Clone the Repository

```bash
git clone https://github.com/abhishekssingh3/CEVA_MuleSoft_Integration.git
cd CEVA_MuleSoft_Integration
```

### 11.3 Build the Application

From the project root, execute:

```bash
mvn clean package
```

The Maven build packages the Mule application and executes the configured build lifecycle.

### 11.4 Run the Application

Import the repository into Anypoint Studio as an existing Mule project and run it using the configured Mule Runtime.

The application should expose the inbound API at:

`http://localhost:9090/orders`

### 11.5 Submit a Sample Order

```bash
curl -X POST http://localhost:9090/orders \
  -H "Content-Type: application/json" \
  -d @src/test/resources/input-order.json
```

Expected successful response:

```json
{
  "orderReference": "CEVA-ORD-1001",
  "downstreamOrderNumber": "SO-CEVA-ORD-1001",
  "status": "ACCEPTED",
  "message": "Order submitted successfully",
  "sourceSystem": "CEVA_ORDER_DEMO"
}
```

### 11.6 Test an Invalid Order

```bash
curl -X POST http://localhost:9090/orders \
  -H "Content-Type: application/json" \
  -d @src/test/resources/invalid-order.json
```

Expected HTTP status: `400`

Additional sample payloads are available under:

`src/test/resources/`

## 12. Testing and Validation

The repository includes sample payloads and an MUnit test suite to support functional validation and regression testing.

### 12.1 Test Artefacts

| Test artefact | Purpose |
|---|---|
| `input-order.json` | Valid inbound order |
| `expected-downstream-order.json` | Expected transformed downstream order |
| `mock-downstream-response.json` | Mock downstream acknowledgement |
| `invalid-order.json` | Invalid order scenario |
| `missing-sku.json` | Missing SKU validation scenario |
| `order-processing-test.xml` | MUnit test suite |

### 12.2 Validation Summary

The implementation has undergone local build and API verification.

| Validation activity | Status |
|---|---|
| Maven application build | Successfully completed |
| Local API request/response verification | Performed |
| Invalid request verification | Performed |
| Missing SKU scenario verification | Performed |
| MUnit automated test execution | To be confirmed in the target Mule runtime environment |

The MUnit test artefacts are included in the repository. Their presence should not be interpreted as confirmation that the complete automated test suite has passed.

## 13. Migration POC Relevance

This application provides representative MuleSoft source artefacts for evaluating AI-assisted integration migration.

The artefacts can be used to assess how source-platform constructs can be analysed, represented in a canonical integration model and translated into executable SEEBURGER iPaaS integration artefacts.

| MuleSoft source artefact | Migration assessment purpose |
|---|---|
| `order-api.xml` | Flow orchestration, processing sequence and connector configuration |
| `order-request.dwl` | Source-to-target data transformation logic |
| `order-response.dwl` | Downstream response transformation |
| `validate-order.dwl` | Validation rules and business logic |
| `config.yaml` | Environment and endpoint configuration |
| `order-api.yaml` | API contract, resource definitions and schemas |
| Global error handler | Error propagation and response behaviour |
| MUnit test suite | Functional validation and regression testing |
| Sample JSON payloads | Input/output comparison and transformation validation |
| `pom.xml` | Application dependencies and connector references |
| `mule-artifact.json` | Mule runtime compatibility metadata |

### 13.1 Potential Migration Assessment Activities

The source package can support the following assessment activities:

1. **Source analysis:** Identify Mule flows, processors, connectors, dependencies and application configuration.
2. **Transformation analysis:** Understand DataWeave scripts, source-to-target field mappings and transformation rules.
3. **API assessment:** Analyse REST resources, methods, payload structures and OpenAPI specifications.
4. **Orchestration assessment:** Identify processing sequences, routing logic and downstream communication patterns.
5. **Error-handling assessment:** Review validation behaviour, exception handling and response management.
6. **Canonical representation:** Determine how the source integration can be represented in a platform-independent integration model.
7. **Target-platform mapping:** Assess how source constructs can be mapped to corresponding SEEBURGER iPaaS capabilities.
8. **Functional parity assessment:** Compare source and target behaviour using sample payloads and regression test scenarios.

OpenAPI import alone is not sufficient to reproduce the complete Mule integration. Flow orchestration, transformation logic, connector behaviour, configuration and error handling must also be considered.

The actual target-platform implementation and its functional equivalence must be independently validated.

## 14. Current Scope and Limitations

The demonstration is intentionally limited to a REST-based order integration scenario.

The following capabilities are outside the current scope:

- Real CEVA ERP, WMS or TMS connectivity.
- Database persistence.
- EDI, AS2 and B2B messaging.
- Message queues and event streaming.
- Batch processing.
- Production authentication and authorisation.
- Production-grade retry and dead-letter handling.
- Production secrets management.
- High availability and performance testing.
- Enterprise monitoring and operational alerting.

These capabilities should only be introduced if agreed as additional POC requirements.

## 15. Repository Deliverables

The repository provides a structured MuleSoft source package containing:

- Mule application implementation.
- OpenAPI specification.
- DataWeave transformation scripts.
- Application configuration and logging.
- Error-handling implementation.
- MUnit test artefacts.
- Sample input and expected output payloads.
- Maven build configuration.
- Technical documentation.

Together, these artefacts provide a starting point for source integration analysis, migration assessment and target-platform implementation activities.

## 16. Disclaimer

This repository contains a synthetic technical demonstration prepared for integration migration assessment.

It is not an official CEVA production integration and does not contain CEVA proprietary integration specifications, production credentials or enterprise connectivity details.

The demonstration does not imply that a target SEEBURGER implementation has already been generated, deployed or validated.

Any migration outcome must be assessed and validated independently against the agreed POC requirements, functional expectations and target-platform capabilities.
