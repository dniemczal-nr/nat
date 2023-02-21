#mvn clean verify -Dcucumber.filter.tags="@PRO_118_ID&V_StatusfromUnderInvestigation_RecommendtoPass" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_118_ID&V_StatusfromUnderInvestigation_RecommendtoPass
@BHFSGEP-3241
@screenshot

Feature: Project Specific - 118 - ID&V Workflows: Status change from Under Investigation to Recommend to Pass via 'Recommend to Pass' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Under Investigation to Recommend to Pass via 'Recommend to Pass' Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Investigation: Key Actions"
    And I do not see field: "Recommend to Pass"

    Examples:
      | user                 | id | performed by          |
      | test-cddinvestigator |    | ttest-cddinvestigator |
