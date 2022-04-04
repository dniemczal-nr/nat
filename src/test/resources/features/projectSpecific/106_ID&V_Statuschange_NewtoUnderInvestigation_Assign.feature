#mvn clean verify -Dcucumber.filter.tags="@PRO_106_ID&V_Statuschange_NewtoUnderInvestigation_AssigntoMe" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_106_ID&V_Statuschange_NewtoUnderInvestigation_Assign
@BHFSGEP-3187
@screenshot

Feature: Project Specific - 106 - ID&V Workflows: Status change from New to Under Investigation via Assign (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from New to Under Investigation via Assign (Single Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    And I see value: "Assign" in field: "textbutton left" in section name: "New: Key Actions"
    And I click element by id: "BHFSIDV_Assign"
    And I enter value: "<search>" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click element by id: "Search"
    When I click on link navigate to Page
    And I click element by id: "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Reassign in Absence" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "validation errors" in : "ab-notification error"
    When I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I enter value: "<search>" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    Then I see link with text: "Under Investigation: Key Actions"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign" in : " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in : " PERFORMED_BY"
    And I see text: "New" in : " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Investigation" in : " TO_STATUS_RESOURCE_KEY"
    And I see text: "Alert Ready For Treatment" in : " REASON_RESOURCE_KEY"

    Examples:
      | user                 | id | performed by       | search             |
      | test-cddsupervisor   | c% | test cddsupervisor | test cddsupervisor |
      | test-cddinvestigator |    |                    |                    |
