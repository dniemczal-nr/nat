@all
@common
@P1
@SearchCustomerScore
Feature: [WLM_BATCH][P1] Search Customer Score

  Background:
    Given I open environment

  @DNBPLATMIG-1872
  Scenario: Search Customer Score
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "%19%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I store value in field: " ORGUNIT" in row: "1" in section name: "Result"
    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    When I run test for following jira stories: "DNBPLATMIG-1912"
    And I see section with name: "Score COntributions"
    And I see field with label: "SM Config" in section: "Score Contributions"
    And I see field with label: "Final CDD Risk Score" in section: "Score COntributions"
    And I store value in field: "SM Config" in section name: "Score Contributions"
    And I clear step specific jiras
    And I click on link with text: "Risk Score Analysis"
    And I click on link with text: "CDD Risk History"
    And I see value: "[SM Config]" in field: "SCENARIO_MODEL_ID"
    And I click on tab with label: "Summary"
    Then I see value: "[ORGUNIT]" in field: "ORGUNIT"
    And I logout from application
    Then I am on login page
