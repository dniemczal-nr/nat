@all
@P1
#@aml
@AML_DuplicateCaseWhileLinkingMoreThanOneAlert

Feature: [DNBPLATMIG-4622] While using shortcut and linking more than one alert to a new case, an empty duplicate case is created too

  Background:
    Given I open environment

    # Creating alerts in prerequirements

  @DNBPLATMIG-4622
  Scenario Outline: [AC S14] Linking alert to the case
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click element by text: "Search"
    And I enter value: "<status>" to filter field: "Status"
    And I press ENTER in field: "Status"
    And I select "3" checkboxes not for assigned user "<assignedUser>" from section with name "Matching Alerts"
    And I click arrow icon button with hint: "Link alert(s) to a new case" and choose text link: "AML - Suspicious Activity"
    Then I see page with title: "Create Case"
    When I enter value: "DNBPLATMIG-4622" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I logout from application


    Examples:
      | user                           | password  | status | assignedUser     |
      | dnb_norwegian_aml_investigator | Password1 | Triage | admin lastname   |
      | admin                          | password  | Triage | Aml Investigator |

  @DNBPLATMIG-4622_2
  Scenario Outline: [AC S14] Validation
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases" if field "INVESTIGATION_LENGTH" is "-1"
    Then I see page with title: "EIM: AML - Suspicious Activity Case:"
    When I click on tab with part of label: "Current Alerts"
    Then I see: "3" rows in section: "Current Alerts"
    And I see following values in table
      | VALUE           | FIELD NAME            | ROW NUMBER | SECTION NAME   |
      | DNBPLATMIG-4622 | cell_EIM_AuditComment | 1          | Current Alerts |
      | DNBPLATMIG-4622 | STATUS_ID             | 2          | Current Alerts |
      | DNBPLATMIG-4622 | STATUS_ID             | 3          | Current Alerts |
    And I logout from application

    Examples:
      | user                           | password  |
      | dnb_norwegian_aml_investigator | Password1 |
      | admin                          | password  |