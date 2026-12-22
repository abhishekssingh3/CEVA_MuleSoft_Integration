# Sample Origin and Adaptation Record

## 1. Purpose

This document records the technical reference, adaptation and intended use of the MuleSoft application included in the CEVA AI-Assisted Integration Migration Proof of Concept (POC).

It provides source traceability, documents the changes made for the order-processing scenario and distinguishes the original sample functionality from the adapted demonstration implementation.

## 2. Technical Reference

The initial technical reference for the application was the Mule API Integration sample available in the WSO2 integration-samples repository.

**Original repository:**

https://github.com/wso2/integration-samples

**Original sample directory:**

`integrator-default-profile/third-party-integration-samples/Mule-API-Integration/`

**Original sample name:**

Mule Customer API Demo.

The original sample demonstrates common MuleSoft integration capabilities, including:

- HTTP Listener-based REST endpoints.
- GET and POST customer operations.
- MySQL database connectivity.
- DataWeave transformations.
- Mule global error handling.
- Maven-based Mule application configuration.

The sample provided a technical reference for the MuleSoft application structure and integration implementation patterns.

## 3. Adaptation and Enhancement

The application was adapted and extended to represent a synthetic order-processing integration aligned with the CEVA migration POC scenario.

The adaptation involved replacing the original customer-management use case with an order-processing flow and introducing additional integration functionality.

| Original sample capability | Adaptation in this project |
|---|---|
| Customer API | Order-processing REST API |
| GET /customers | Removed |
| POST /customers | Replaced with POST /orders |
| MySQL database configuration | Removed from the demonstration |
| Customer data transformation | Order request transformation |
| Customer response | Standardised order acknowledgement |
| Database connector functionality | Replaced with mock downstream REST communication |
| No outbound order submission flow | Added HTTP request to mock downstream endpoint |
| Original customer demo documentation | New CEVA order integration documentation |

The resulting application represents a REST-to-REST integration scenario with request validation, data transformation, downstream communication, response transformation and error handling.

## 4. Demonstration-Specific Artefacts

The adapted application includes the following implementation artefacts:

| Artefact | Purpose |
|---|---|
| `order-api.xml` | Mule application flows and integration orchestration |
| `order-request.dwl` | Inbound-to-downstream order transformation |
| `order-response.dwl` | Downstream acknowledgement transformation |
| `validate-order.dwl` | Order validation logic |
| `order-api.yaml` | OpenAPI 3.0.3 API specification |
| `config.yaml` | Application and endpoint configuration |
| `log4j2.xml` | Logging configuration |
| `input-order.json` | Valid sample order |
| `expected-downstream-order.json` | Expected transformed order |
| `mock-downstream-response.json` | Simulated downstream acknowledgement |
| `invalid-order.json` | Negative validation test input |
| `missing-sku.json` | Missing SKU validation scenario |
| `order-processing-test.xml` | MUnit test suite |

These artefacts support the demonstration of the adapted integration scenario and provide a structured source package for migration assessment.

## 5. Synthetic Data and Endpoint Notice

All order identifiers, customer identifiers, product codes, prices and endpoint values used in this project are synthetic.

The mock downstream API runs locally as part of the demonstration application.

No real CEVA customer, order, shipment, financial or operational data is included.

No connection to CEVA production or non-production enterprise systems is configured.

## 6. Intellectual Property and Licensing

The original WSO2 sample is available through the WSO2 integration-samples repository, which identifies its licensing as Apache License 2.0.

Original source notices and applicable licence requirements must be preserved where relevant to any retained or adapted upstream material.

The Apache License 2.0 text and applicable copyright or attribution notices must accompany redistribution as required by the licence.

This adaptation record does not replace the original repository licence or any applicable third-party notices.

The demonstration-specific order-processing logic, mappings, configuration and documentation should be assessed separately for their applicable ownership and licensing.

## 7. Intended Use

The adapted application is intended to support:

- MuleSoft source integration analysis.
- Integration artefact inventory and assessment.
- DataWeave transformation analysis.
- REST API and connector identification.
- Common Integration Model (CIM) assessment.
- AI-assisted source-to-target migration evaluation.
- Functional parity and regression testing.
- SEEBURGER target implementation feasibility assessment.

## 8. Known Limitations

This application is a synthetic technical demonstration and is not intended for production deployment.

The current implementation does not include:

- Real CEVA enterprise system connectivity.
- Production database integration.
- EDI, AS2 or B2B messaging.
- Enterprise message queues or event streaming.
- Production authentication and authorisation.
- Production-grade retry and dead-letter handling.
- High availability and performance testing.

The presence of an OpenAPI specification does not imply that the complete integration behaviour can be generated from the API contract alone.

The source orchestration, transformation logic, connector behaviour, configuration and error handling must also be considered during migration assessment.

## 9. Adaptation and Validation Status

| Attribute | Description |
|---|---|
| Project name | CEVA MuleSoft Order Integration |
| Source platform | MuleSoft |
| Target migration platform | SEEBURGER iPaaS |
| Integration pattern | REST-to-REST order processing |
| Demonstration type | Synthetic technical POC source application |
| Technical reference | WSO2 Mule API Integration sample |
| Application adaptation | Order-processing integration scenario |
| Maven build | Successfully completed |
| Local API verification | Performed |
| MUnit automated test execution | Pending confirmation |

The application has been adapted to demonstrate the intended order-processing integration pattern. The Maven build and local API verification have been performed, while the complete automated MUnit test execution remains subject to confirmation in the target Mule runtime environment.
