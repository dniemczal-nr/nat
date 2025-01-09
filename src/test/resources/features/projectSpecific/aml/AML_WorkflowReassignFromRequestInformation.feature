@all
@aml
@P3
@AML_Alert_WorkflowsReassignFromRequestInformation
Feature: [EIM WORKFLOWS] Ability to reassign an alert with the status "request for information"

  Background:
    Given I open environment

  @DNBPLATMIG-6586
  Scenario Outline: Full workflow verification
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    And I click Key Action button with label: "Request for Information"
    And I select value: "Further Information Required from BU" from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    Then I see Key Action button with label: "Assign"
    When I click Key Action button with label: "Assign"
    And I select value: "Alert Ready for Treatment" from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I enter value: "AML SA Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    Then I see success containing message: "Workflow action completed."

    Examples:
      | user  | password | domain                    |
      | admin | password | AML - Suspicious Activity |