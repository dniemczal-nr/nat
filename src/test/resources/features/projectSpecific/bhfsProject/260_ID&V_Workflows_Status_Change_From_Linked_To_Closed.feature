#mvn clean verify -Dcucumber.filter.tags="@PRO_260_ID&V_Workflows_Status_Change_From_Linked_To_Closed" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_260_ID&V_Workflows_Status_Change_From_Linked_To_Closed
@BHFSGEP-3254
@screenshot

Feature: Project Specific - 260 - ID&V Workflows: Status change from Linked to Closed - IDV Review Failed via 'Unlink' Case Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Workflows: Status change from Linked to Closed - IDV Review Failed via 'Unlink' Case Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Closed-IDV Review Failed" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Closed-IDV Review Failed: Key Actions"
    And I do not see value: "Link to New Case" in field: "Closed-IDV Review Failed: Key Actions"

    Examples:
      | user                 | id   |
      | test-cddinvestigator | CDD% |