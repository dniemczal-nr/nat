@all
#@wlm
@P2
@WLM_NewActionsNotAvailableFromAdHocLookup

Feature: [WLM][P2][DNBPLATMIG-4978] New workflow actions on alert not available directly from the Adhoc lookup screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4978_1
  Scenario Outline: Generating alert from Ad hoc Lookup
    When I select menu option: "Watchlist Manager->Ad hoc Lookup" to call screen
    # Changing to SWIFT_US
    And I select value: "<dataSource>" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    Then I see value: "SWIFT_US" in field: "pairRight fieldspan_sys_wlm_field_singlelookup_DS_Name"
    # REVOLUTIONARY ORGANIZATION 17 NOVEMBER
    When I enter value: "<alertingText>" to text field: "50l"
    And I click button with label: "Perform"
    # Getting ALERT_IDENTIFIER
    And I click icon button with hint: "Alert ID"
    And I click on link in row: "1" in field "cell_WLM_AlertsListPopUp_AlertIdentifier" in popup name: ""
    And I click on tab with part of label: "Alert Details"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

    Examples:
      | dataSource | alertingText                           |
      | SWIFT_US   | REVOLUTIONARY ORGANIZATION 17 NOVEMBER |

  @DNBPLATMIG-4978_2
  Scenario: Assign To Me key action
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select value: "Assign To Me" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I click on tab with part of label: "Alert Details"
    Then I see value: "Under Investigation" in field: "pairRight fieldspan_WLM_AlertDetails_Status"
    And I logout from application

  @DNBPLATMIG-4978_3
  Scenario: Validating key action dropdown
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I do not see following values in dropdown field
      | VALUE                           | DROPDOWN FIELD NAME |
      | Close                           | workflowActionId    |
      | Request Transaction Information | workflowActionId    |
    But I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | Assign To Me | workflowActionId    |
      | Assign       | workflowActionId    |
      | Confirm      | workflowActionId    |
      | Disprove     | workflowActionId    |
    And I logout from application


