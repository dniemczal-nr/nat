@all
@common
@P2
@CDDODD_HomePage
Feature: [CDD][P2] CDD_ODD Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-636
  @DNBPLATMIG-2089
  Scenario: I check HomePage for CDD Alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Accept"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_MassCloseAcceptPopUpDNB_CDD_MassCloseAccept_SaveMassAction10_spanicon"
    And I see warning containing message: "You are able to close alerts in status Under Investigation or Linked"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign To Me"
    And I go to Home Page
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "CDD - Close Accept"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_CDD_MassCloseAcceptPopUpDNB_CDD_MassCloseAccept_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed"
    Then I logout from application

  @DNBPLATMIG-636
  @DNBPLATMIG-2089
  Scenario: I check HomePage for ODD Alerts
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1744"
    And I click on link with text: "Mass - Close"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_ODD_MassActionWorkflow_PopupDNB_ODD_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I enter value: "New" to filter field: "Status"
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
    And I see warning containing message: "You are able to Close alerts only in status New or Under Investigation."
    Then I logout from application


  @DNBPLATMIG-1704
  Scenario: mass assign in CDD/ODD homepage
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Norway SME" to filter field: "Org. Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "aml controller" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I logout from application
    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I go to Home Page
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I go to Home Page
    And I enter value: "Awaiting Information" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign"
    And I see warning containing message: "WRN5598 - You can only mass assign CDD alerts in a status of 'New' or 'Under Investigation'."
    And I clear filters on interactive section
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Norway SME" to filter field: "Org. Unit"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
#    Assign to me
    And I clear filters on interactive section
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign To Me"
    And I see success containing message: "Workflow action completed"
#    ODD
    And I click element with label: "ODD Alerts"
    And I enter value: "Awaiting Information" to filter field: "Status"
    And I enter value: "Norway" to filter field: "Org. Unit"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign"
    And I see warning containing message: "You can only mass assign ODD alerts in a status of 'New', 'Under Investigation' or 'Linked'"
    And I clear filters on interactive section
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Norway SME" to filter field: "Org. Unit"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
#    Assign to me
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign To Me"
    And I see success containing message: "Workflow action completed"
    Then I logout from application

  @DNBPLATMIG-1704
  @DNBPLATMIG-2467
  Scenario: mass assign in CDD/ODD homepage - Assign To Me
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    CDD
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "CDD Alerts"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click button with label: "Assign To Me"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "CDD Alerts"
#    ODD
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "ODD Alerts"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click button with label: "Assign To Me"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "ODD Alerts"
    Then I logout from application

  @DNBPLATMIG-2033
  Scenario: Case ID being hyperlink
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "a" to filter field: "Customer Name"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I enter value: "[CASE_NAME]" to filter field: "Case Name"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "All Cases"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    Then I logout from application