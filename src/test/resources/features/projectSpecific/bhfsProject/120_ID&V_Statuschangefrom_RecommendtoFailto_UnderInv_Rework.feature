#mvn clean verify -Dcucumber.filter.tags="@PRO_120_ID&V_Statuschangefrom_RecommendtoFailto_UnderInv_Rework"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_120_ID&V_Statuschangefrom_RecommendtoFailto_UnderInv_Rework
@BHFSGEP-3244
@screenshot

Feature: Project Specific - 120 - ID&V Workflows: Status change from Recommend to Fail to Under Investigation via 'Re-work' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Recommend to Fail to Under Investigation via Re-work Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Fail: Key Actions"
    And I do not see field: "Re-work"

    Examples:
      | user                 | id | performed by         |
      | test-cddinvestigator |    | test-cddinvestigator |
