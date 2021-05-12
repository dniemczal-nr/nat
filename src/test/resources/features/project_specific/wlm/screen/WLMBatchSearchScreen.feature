#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@ignore
@REVIEW_ME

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
    And I click on link in row: "1" in field "CDD_RISK_POPUP" in section name: "WLM Batch Alerts"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    And I select menu option: "Logout" to call screen
    Then I am on login page
