@Visa_CaaS
@Visa_Sanity
@Caas_Pojo
Feature: CaaS response validation using POJOs

  Scenario: Validate CaaS response structure and statuses
    When I send json CaaS message via REST API from file "payment_entity_payload.txt" and store response
    Then CaaS response structure and status rules are valid