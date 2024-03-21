@all
@cdd_odd
@P2
@CddOdd_ScoreIsRoundedOffInsideAlertsTab

Feature: [CDDODD][P2][DNBPLATMIG-2765] Score is rounded off inside Alerts tab on Customer page

  Background:
    Given I open environment

  @DNBPLATMIG-2765
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-2765] Validation of FINAL_SCORE variable
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "Alerts"
    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I store value in field: "FINAL_RISK_SCORE"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I logout from application
    And I log into application by login: "holistic_customer_2" and password: "Password1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "Alerts - All Orgs"
    And I click on tab with label: "CDD - All Orgs"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " ALERT_SCORE" in row: "1" in section name: "CDD - All Orgs"
    And I logout from application

    Examples:
      | custID    |
      | 123456789 |