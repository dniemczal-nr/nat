#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@wlm_batch
@P2
@WLMBatch_SearchAlertScreen
Feature: [WLM_BATCH][P2] WLM Batch - Search Screen - Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-1202
    @DNBPLATMIG-1772
  Scenario: Check CDD Risk Popup on WLM Home Page in WLM Batch Alert main screen.
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I run test for following jira stories: "DNBPLATMIG-1237"
    And I click icon button with hint: "CDD Risk", in row: "1" in field " CDD_RISK_POPUP" in section name: "WLM Batch Alerts"
    And I store value in field: "RISK_SCORE"
    And I store value in field: "ASSIGNED_RISK_LEVEL"
    And I store value in field: "CALCULATED_RISK_LEVEL"
    And I store value in field: "RISK_SOURCE"
    And I store value in field: "LAST_SCORE_DATE"
    And I store value in field: "PERFORMED_BY"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2022"
    And I see column with name: "Priority"
    And I enter value: "High" to filter field: "Priority"
    And I see value: "High" in field: " PRIORITY" in row: "1" in section name: "WLM Batch Alerts"
    And I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click element with label: "Subject Details"
    And I click icon button with hint: "CDD Risk"
    And I see value: "[RISK_SCORE]" in field: "RISK_SCORE"
    And I see value: "[CALCULATED_RISK_LEVEL]" in field: "CALCULATED_RISK_LEVEL"
    And I see value: "[RISK_SOURCE]" in field: "RISK_SOURCE"
    And I see value: "[PERFORMED_BY]" in field: "PERFORMED_BY"
#    And I see part of value: "[LAST_SCORE_DATE]" in field: "LAST_SCORE_DATE"
    And I click icon button with hint: "Close"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2346
  Scenario: Watch List Manager View
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I see section with name: "Search for WLM Alerts"
    And I see section with name: "Matching WLM Alerts"
    And I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM                          | DOMAIN_ID           |
      | WLM - Employee               | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I see any value in field: "ALERT_IDENTIFIER" in row: "1" in section: "outerSectionWLM_AlertsSearchResults"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2346
  Scenario: Check Type/subtype in All alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2775
  Scenario: [AC S3] All alerts screen: For WLM RT alerts source should be displayed  as Real Time (not Batch)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select value: "ALERT_IDENTIFIER" from "SELECT_MAX_WLM_RT_ALERT" where "SOURCE_SYSTEM <> INPUT_TYPE"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see column with name: "Source"
    And I wait for end of the processing
    Then I see value: "Real Time" in field: "SOURCE_SYSTEM" in row: "1" in section name: "Matching Alerts"
    And I logout from application
