#mvn clean verify -Dcucumber.filter.tags="@PRO_113_ID&V_Statuschangefrom_RecommendtoPassto_UnderInv_Rework"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_113_ID&V_Statuschangefrom_RecommendtoPassto_UnderInv_Rework
@BHFSGEP-3245
@screenshot

Feature: Project Specific - 113 - ID&V Workflows: Status change from Recommend to Pass to Under Investigation via 'Re-work' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Recommend to Pass to Under Investigation via Re-work Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "Recommend to Pass" from dropdown list with name: "STATUS_ID"
    And I select option value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Pass: Key Actions"
    And I see value: "Re-work" in field: "textbutton left" in section name: "Recommend to Pass: Key Actions"
    When I click element by id: "BHFSIDV__uReworkAlertFromPass"
    And I select value: "Additional Investigation Required" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Re-work" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "Recommend to Pass" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Investigation" in: " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user               | id | performed by       | status id |
      | test-cddsupervisor |    | test cddsupervisor | 1143      |
