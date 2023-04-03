@all
@common
@P1
@SearchCustomerScore
Feature: [WLM_BATCH][P1][DNBPLATMIG-1872][DNBPLATMIG-2219] Search Customer Score

  Background:
    Given I open environment

  @DNBPLATMIG-1872
  @DNBPLATMIG-2219
  Scenario: [AC S3] Search Customer Score
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "CDD Alerts"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID"
    And I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I store value in field: " ORGUNIT" in row: "1" in section name: "Result"
    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    When I run test for following jira stories: "DNBPLATMIG-1912"
    And I see section with name: "Score Contributions"
    And I see field with label: "SM Config" in section: "Score Contributions"
    And I see field with label: "Final CDD Risk Score" in section: "Score Contributions"
    And I store value in field: "SCENARIO_MODEL_ID" in section name: "Score Contributions"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2219"
    Then I click button with label: "Risk Score Analysis"
    And I click on link with text: "CDD Risk History"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID"
    And I click on tab with label: "Summary"
    And I logout from application