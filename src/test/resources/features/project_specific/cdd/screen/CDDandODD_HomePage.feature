@ignore
@REVIEW_ME

@common
@P2
@CDDODD_HomePage
Feature: [CDD][P2] CDD_ODD Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-636
  Scenario: I check HomePage for CDD Alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click on link with text: "Mass - Close Accepted"
    And I select value: "Client identified" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_MassActionWorkflow_PopupDNB_CDD_SaveMassAction10_spanicon"
    And I see warning containing message: "You are able to close alerts in status Recommend to Accept/Reject"
    And I enter value: "Recommend to Accept" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "CDD Alerts"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click on link with text: "Mass - Close Accepted"
    And I select value: "Client identified" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click button with label: "Mass - Close Accepted" in popup section
    And I see success containing message: "Workflow action completed"
    Then I logout from application

  @DNBPLATMIG-636
  Scenario: I check HomePage for ODD Alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1744"
    And I click on link with text: "Mass - Close"
    And I select value: "Already Reported" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click button with label: "Mass - Close" in popup section
    And I see warning containing message: "You are able to close alerts in status Recommend to Accept/Reject"
    And I enter value: "Awaiting Information" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "ODD Alerts"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click on link with text: "Mass - Close Accepted"
    And I select value: "Already Reported" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click button with label: "Mass - Close" in popup section
    And I see success containing message: "Workflow action completed"
    Then I logout from application

  @DNBPLATMIG-1704
  Scenario: mass assign in CDD/ODD homepage
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign To Me"
    And I see success containing message: "Workflow action completed"
    And I click on tab with label: "ODD Alerts"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign To Me"
    And I see success containing message: "Workflow action completed"
    Then I logout from application


