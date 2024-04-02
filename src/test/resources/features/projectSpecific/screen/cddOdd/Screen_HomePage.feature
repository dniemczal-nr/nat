@all
@screen
@P2
@CDDODD_HomePage
Feature: [CDD][P2] Screen CDD ODD - Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-636
  @DNBPLATMIG-2089
  Scenario: [DNBPLATMIG-636][DNBPLATMIG-2089] I check HomePage for CDD Alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Accept"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_MassCloseAcceptPopUpDNB_CDD_MassCloseAccept_SaveMassAction10_spanicon"
    Then I see warning containing message: "You are able to close alerts in status Under Investigation or Linked"
    # Successfully Mass Close tested in CddOdd_WorkflowCdd.feature
    And I logout from application

  @DNBPLATMIG-636
  @DNBPLATMIG-2089
  Scenario: [DNBPLATMIG-636][DNBPLATMIG-2089] I check HomePage for ODD Alerts
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I run test for following jira stories: "DNBPLATMIG-1744"
    And I click on link with text: "Mass - Close"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_ODD_MassActionWorkflow_PopupDNB_ODD_SaveMassAction10_spanicon"
    Then I see success containing message: "Workflow action completed."
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I go to Home Page
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I enter value: "Awaiting Information" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "ODD Alerts"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click on link with text: "Mass - Close"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_ODD_MassActionWorkflow_PopupDNB_ODD_SaveMassAction10_spanicon"
    Then I see warning containing message: "You are able to Close alerts only in status New or Under Investigation."
    And I logout from application

    # DNBPLATMIG-2467 Assign To Me workflow action already tested
    # DNBPLATMIG-2033 Creating Case already tested in a lot of scenarios