#mvn clean verify -Dcucumber.filter.tags="@PRO_151_ID&V_Statuschangeto_RecommendtoPassfailfrom_UnderInv_Rework" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_151_ID&V_Statuschangeto_RecommendtoPassfailfrom_UnderInv_Rework
@BHFSGEP-0000
@screenshot

Feature: Project Specific - 151 - Status change to Recommend to Pass/Fail from Under Investigation via Re-work Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change to Recommend to Pass/Fail from Under Investigation via Re-work Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I see value: "<statusid>" in field: "textbutton left" in section name: "<keyactions>"
    When I click element by id: "<statusid>"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"

    Examples:
      | user  | id           | keyactions                       | statusid                       |
      | admin | CDDIDV239557 | Under Investigation: Key Actions | BHFSIDV__uRecommentAlertToPass |
      | admin | CDDIDV239558 | Under Investigation: Key Actions | BHFSIDV__uRecommendToFail      |
