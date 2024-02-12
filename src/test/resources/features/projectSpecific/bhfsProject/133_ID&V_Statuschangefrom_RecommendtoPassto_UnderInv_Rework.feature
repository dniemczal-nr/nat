#mvn clean verify -Dcucumber.filter.tags="@PRO_133_ID&V_Statuschangefrom_RecommendtoPassto_UnderInv_Rework"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_133_ID&V_Statuschangefrom_RecommendtoPassto_UnderInv_Rework
@BHFSGEP-0000
@screenshot

Feature: Project Specific - 133 - Status change from Recommend to Pass/Fail to Under Investigation via 'Re-work' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Recommend to Pass/Fail to Under Investigation via Re-work Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select option value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I see value: "Re-work" in field: "textbutton left" in section name: "<keyactions>"
    When I click element by id: "<reworkid>"
    And I select value: "Additional Investigation Required" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user  | id      | status id | keyactions                     | reworkid                      |
      | admin | CDDIDV% | 1143      | Recommend to Pass: Key Actions | BHFSIDV__uReworkAlertFromPass |
      | admin | CDDIDV% | 1142      | Recommend to Fail: Key Actions | BHFSIDV__uReworkAlertFromFail |
