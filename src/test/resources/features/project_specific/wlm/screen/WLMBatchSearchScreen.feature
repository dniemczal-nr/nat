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
  Scenario: Check CDD Risk Popup on WLM Home Page in WLM Batch Alert main screen.
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I run test for following jira stories: "DNBPLATMIG-1237"
    And I click icon button with hint: "CDD Risk", in row: "1" in field " CDD_RISK_POPUP" in section name: "WLM Batch Alerts"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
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
