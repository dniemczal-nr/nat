@ignore
@common
@P1
@UNDONE
@AML_DuplicateCaseWhileLinkingMoreThanOneAlert

Feature: [AML][P1][DNBPLATMIG-4622] Workflow - While using shortcut and linking more than one alert to a new case, an empty duplicate case is created too

  Background:
    Given I open environment

  @DNBPLATMIG-4622_Prerequisites
  Scenario Outline: [AC S14] Creating alerts
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with narrativeCase: "<string>", type: "<string>", organizationUnit: "<string>"
    And I create new Alert with alertDescription: "DNBPLATMIG-4622", type: "AML - Suspicious Activity", organizationUnit: "<orgUnit>", score: "<score>"
    And I logout from application

    Examples:
      | user                           | password  | orgUnit   | score |
      | admin                          | password  | Group     | 55    |
      | admin                          | password  | Markets   | 100   |
      | admin                          | password  | Shared    | 101   |
      | dnb_norwegian_aml_investigator | Password1 | Other     | 101   |
      | dnb_norwegian_aml_investigator | Password1 | Norway LC | 50    |
      | dnb_norwegian_aml_investigator | Password1 | Norway PB | 100   |

  @DNBPLATMIG-4622_1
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