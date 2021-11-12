@all
@common
@P2
@WorkflowPermission
Feature: [BASE][P2] WLM Permission

  Background:
    Given I open environment

  @DNBPLATMIG-2468
  Scenario: WLM Permission - From AML analyst login,Application should through proper understandable  warning for
  Assign international unit alert to investigator user. (CDD)
    When I log into application by login: "admin" and password: "password"
    And I create user with login: "testCDD", firstName: "test", lastName: "CDD", password: "Password1", groups: "Prg-NR_Norway_SME_CDD-DNB|Prg-NR_Login-DNB"
    And I go to Home Page
    And I click on tab with label: "CDD Alerts"
    And I enter value: "Norway PM" to filter field: "Org. Unit"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click on link with text: "Assign"
    And I enter value: "test CDD" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see warning containing message: "You have selected User who does not have sufficient permissions to handle all chosen Alerts."
    And I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-2468
  Scenario: WLM Permission - From AML analyst login,Application should through proper understandable  warning for
  Assign international unit alert to investigator user. (ODD)
    When I log into application by login: "admin" and password: "password"
    And I create user with login: "testODD", firstName: "test", lastName: "ODD", password: "Password1", groups: "Prg-NR_Norway_SME_ODD-DNB|Prg-NR_Login-DNB"
    And I go to Home Page
    And I click on tab with label: "ODD Alerts"
    And I enter value: "Chile PB" to filter field: "Org. Unit"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click on link with text: "Assign"
    And I enter value: "test ODD" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see warning containing message: "You have selected User who does not have sufficient permissions to handle all chosen Alerts."
    And I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-2468
  Scenario: WLM Permission - From AML analyst login,Application should through proper understandable  warning for
  Assign international unit alert to investigator user. (AML)
    When I log into application by login: "admin" and password: "password"
    And I create user with login: "testAML", firstName: "test", lastName: "AML", password: "Password1", groups: "Prg-NR_Norway_SME_AML-DNB|Prg-NR_Login-DNB"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    And I enter value: "Norway Eiendom" to filter field: "Org. Unit"
    And I enter value: "Triage" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "AML Alerts"
    And I click on link with text: "Assign"
    And I enter value: "test AML" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see warning containing message: "You have selected User who does not have sufficient permissions to handle all chosen Alerts."
    And I click button with label: "Cancel"
    And I logout from application


  @DNBPLATMIG-2468
  Scenario: WLM Permission - From AML analyst login,Application should through proper understandable  warning for
  Assign international unit alert to investigator user. (WLM)
    When I log into application by login: "admin" and password: "password"
    And I create user with login: "testWLM", firstName: "test", lastName: "WLM", password: "Password1", groups: "Prg-NR_Norway_SME_WLMBatch-DNB|Prg-NR_Login-DNB"
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "WLM Norway" to filter field: "Org. Unit"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Alerts"
    And I click on link with text: "Assign"
    And I enter value: "test WLM" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see warning containing message: "You have selected User who does not have sufficient permissions to handle all chosen Alerts."
    And I click button with label: "Cancel"
    And I logout from application
