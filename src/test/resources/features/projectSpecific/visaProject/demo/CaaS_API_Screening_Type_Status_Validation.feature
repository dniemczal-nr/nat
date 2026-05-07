@Visa_CaaS
@Visa_Sanity
#@Visa_Regression
Feature: CaaS response validation using POJOs

  Scenario Outline: Validate CaaS screening result for <screeningType> has status <screeningStatus>
    When I send json CaaS message via REST API from file "<payloadFile>" and store response
    Then CaaS screening result for type "<screeningType>" should have status "<screeningStatus>"

    Examples:
      | payloadFile                | screeningType  | screeningStatus |
      | payment_entity_payload.txt | LiveMonitoring | REJECTED        |
      | payment_entity_payload.txt | PAYMENT        | APPROVED        |
      | payment_entity_payload.txt | ENTITY         | ERROR           |