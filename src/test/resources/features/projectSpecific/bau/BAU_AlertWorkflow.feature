@all
@bau
@P2
@AlertWorkflowsBAU
Feature: [BAU][P2] BAU - Alert Workflow

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Features from @DNBES-305 already covered in different scenarios

  # Alert and case created in prerequirements

  @DNBES-17
  Scenario Outline: [DNBES-17] Home Page - The text field and reason drop down must not be mandatory in following mass actions: reassigning an alert, Linking to an existing case
    When I click element with label: "AML Alerts"
    And I enter value: "<description>" to filter field: "Description"
    And I click on select check box in row: "1" in section name: "AML Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "aml controller" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear filters on interactive section
    And I go to Alert with description: "<description>"
    Then I see value: "aml controller" in field: "pairRight fieldspan_AML__AssignedTo"
    And I logout from application

    Examples:
      | description        |
      | DNBES-17 Home Page |

  @DNBES-17
  Scenario Outline: [DNBES-17] Searching Alerts screen - The text field and reason drop down must not be mandatory in following key actions: reassigning an alert, Linking to an existing case
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I enter value: "<description>" to filter field: "Description"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on link with text: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I enter value: "<description>" to filter field: "Description"
    Then I see value: "userek test" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    When I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I enter value: "<description>" to text field: "ALTERNATE_CASE_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | description         |
      | DNBES-17 All Alerts |

  @DNBES-17
  Scenario Outline: [DNBES-17] Open AML Alerts section - The text field and reason drop down must not be mandatory in following key actions: reassigning an alert, Linking to an existing case
    When I go to Alert with description: "<description>"
    And I link Alert to New Customer as Main Subject with customerName: "%RUDD%"
    And I select tab: "Alert Details" in Assemble and View Alert Information menu
    And I store value in field: "ALERT_IDENTIFIER"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "%RUDD%"
    And I select tab: "Alert Details" in Assemble and View Alert Information menu
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on select check box in row: "1" in section name: "Open AML Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see value: "userek test" in field: " ASSIGNED_TO" in row: "1" in section name: "Open AML Alerts"
    When I click on select check box in row: "1" in section name: "Open AML Alerts"
    And I click icon button with hint: "Link alert(s) to an existing case"
    And I enter value: "<description>" to text field: "ALTERNATE_CASE_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | description              |
      | DNBES-17 Open AML Alerts |

  @DNBES-57
  Scenario: Alert Workflow - AML Migration 7.7 Phase2: When an alert is "assigned to me" this action should disappear, and "assign" function should be edited to "reassign". This is should only be the workflow for Alerts NOT for cases.
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "AML Alerts"
    And I click radio button with label: "Unassigned"
    And I enter value: "AML - Suspicious Activity" to filter field: "Type/Sub-Type"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "AML Alerts"
    And I see alert status: "New"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.NEW_NOT_ASSIGNED.ACTIONS"
    When I click Key Action button with label: "Assign To Me"
    Then I see alert status: "Triage"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.TRIAGE_ASSIGNED.ACTIONS"
    When I click Key Action button with label: "Reassign"
    And I click button with label: "Save"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    Then I see alert status: "Triage"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.AML.ALERT.STATUS.TRIAGE_NOT_ASSIGNED.ACTIONS"
    And I logout from application