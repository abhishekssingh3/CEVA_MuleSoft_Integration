# Sample Origin and Adaptation Record

## 1. Purpose

This document records the origin, adaptation and intended use of the MuleSoft application used in the CEVA AI-assisted integration migration POC.

It provides basic source traceability and distinguishes the original demonstration material from the synthetic CEVA order integration scenario.

## 2. Original Sample

The starting point for this project was the Mule API Integration sample obtained from the WSO2 integration-samples repository.

Original repository:

https://github.com/wso2/integration-samples

Original sample directory:

`integrator-default-profile/third-party-integration-samples/Mule-API-Integration/`

Original sample description:

Mule Customer API Demo.

The original application demonstrated:

- MuleSoft HTTP Listener.
- GET and POST customer endpoints.
- MySQL database connectivity.
- Basic DataWeave transformations.
- Mule global error handling.
- Maven-based Mule application configuration.

The original sample was used as a technical starting point, not as a CEVA business integration.

## 3. Adaptation Performed

The sample was adapted to represent a synthetic order-processing integration.

| Original implementation | Adapted implementation |
|---|---|
| Customer API | Order API |
| GET /customers | Removed |
| POST /customers | Replaced with POST /orders |
| MySQL database configuration | Removed |
| Customer transformation | Order request transformation |
| Customer response | Order acknowledgement response |
| Database connector | Removed from intended dependencies |
| No outbound REST integration | HTTP request to mock downstream endpoint |
| Customer demo documentation | CEVA order integration documentation |

## 4. New Demonstration Artefacts

The adapted project introduces:

- `order-api.xml` – Mule integration flows.
- `order-request.dwl` – Inbound-to-downstream order transformation.
- `order-response.dwl` – Downstream-to-caller response transformation.
- `order-api.yaml` – OpenAPI 3.0.3 contract.
- `config.yaml` – Application and endpoint configuration.
- `input-order.json` – Valid sample order.
- `expected-downstream-order.json` – Expected transformed order.
- `mock-downstream-response.json` – Simulated downstream acknowledgement.
- `invalid-order.json` – Negative validation test input.

## 5. Synthetic Data and Endpoint Notice

All order identifiers, customer identifiers, product codes, prices and endpoint values in this project are synthetic.

The mock downstream API runs locally as part of the demonstration application.

No real CEVA customer, order, shipment, financial or operational data is included.

No connection to CEVA production or non-production enterprise systems is configured.

## 6. Intellectual Property and Licensing

The original sample's licence and attribution requirements must be reviewed and retained when redistributing the adapted project.

This adaptation record does not replace the original repository licence.

The adapted application contains new demonstration-specific integration logic and documentation. The original sample should be acknowledged as the starting point.

## 7. Intended Use

This project is intended for:

- MuleSoft source integration analysis.
- Integration artefact inventory.
- DataWeave transformation analysis.
- API and connector identification.
- Common Integration Model (CIM) assessment.
- AI-assisted source-to-target migration evaluation.
- Functional parity and regression testing.
- SEEBURGER target implementation feasibility assessment.

## 8. Known Limitations

This sample is not a production integration.

Runtime compatibility, Maven packaging, Mule deployment, HTTP behaviour and automated tests must be validated independently.

The presence of an OpenAPI specification does not imply that all integration behaviour can be generated from the specification alone.

The original sample's licence and the target platform's supported artefact-generation capabilities must be considered before using the project in any external demonstration or redistribution.

## 9. Adaptation Status

**Project name:** CEVA MuleSoft Order Integration Demo

**Source platform:** MuleSoft

**Target migration platform:** SEEBURGER iPaaS

**Integration pattern:** REST-to-REST order processing

**Demonstration type:** Synthetic technical POC source application

**Validation status:** Under development; runtime and automated test validation pending.