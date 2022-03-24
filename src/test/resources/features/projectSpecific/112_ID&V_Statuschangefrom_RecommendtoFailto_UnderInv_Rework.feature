#mvn clean verify -Dcucumber.filter.tags="@PRO_112_ID&V_Statuschangefrom_RecommendtoFailto_UnderInv_Rework" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_112_ID&V_Statuschangefrom_RecommendtoFailto_UnderInv_Rework
@BHFSGEP-3244
@screenshot

Feature: Project Specific - 112 - ID&V Workflows: Status change from Recommend to Fail to Under Investigation via 'Re-work' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Recommend to Fail to Under Investigation via Re-work Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Fail: Key Actions"
    And I see value: "Re-work" in field: "textbutton left" in section name: "Recommend to Fail: Key Actions"
    When I click element by id: "BHFSIDV__uReworkAlertFromFail"
    And I select value: "Additional Investigation Required" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in : "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Re-work" in : " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in : " PERFORMED_BY"
    And I see text: "Recommend to Fail" in : " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Investigation" in : " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user                 | id | performed by       |
      | test-cddsupervisor   |    | test cddsupervisor |
      | test-cddinvestigator |    |                    |
