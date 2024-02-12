#mvn clean verify -Dcucumber.filter.tags="@PRO_154_CDDAlert_Updates_to_Assign_Workflowaction"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@Smoke_Tests
@NetRevealGenericPermissionsCdd
@PRO_154_CDDAlert_Updates_to_Assign_Workflowaction
@BHFSGEP-4949
@screenshot

Feature: Project Specific - 154 - QC CDD Alert - updates to Assign workflow action (new reason, mandatory comment)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD Alert - updates to Assign workflow action (new reason, mandatory comment)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I see value: "Assign" in field: "textbutton left" in section name: "<key actions>"
    When I click element by text: "Assign"
    And I enter value: "test cddinvestigator" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I select value: "CDD Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Recommend to Reject - Alert to be referred for further investigation" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Investigation" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Recommend to Reject - Alert to be referred for further investigation" in: " REASON_RESOURCE_KEY"

    Examples:
      | user               | id    | performed by       | status              | key actions                      |
      | test-cddsupervisor | CDDR% | test cddsupervisor | New                 | New: Key Actions                 |
      | test-cddsupervisor | CDDR% | test cddsupervisor | Under Investigation | Under Investigation: Key Actions |
      | test-cddsupervisor | CDDR% | test cddsupervisor | Recommend to Reject | Recommend to Reject: Key Actions |
      | test-cddsupervisor | CDDR% | test cddsupervisor | Recommend to Accept | Recommend to Accept: Key Actions |