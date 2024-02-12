#mvn clean verify -Dcucumber.filter.tags="@PRO_115_ID&V_Statusremains_same_after_Assign"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_115_ID&V_Statusremains_same_after_Assign
@BHFSGEP-3239
@screenshot

Feature: Project Specific - 115 - ID&V Workflows: Status remains same after 'Assign' (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status remains same after 'Assign'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation (IDV)" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Investigation (IDV): Key Actions"
    And I do not see field: "Assign"

    Examples:
      | user                 | id | performed by         |
      | test-cddinvestigator |    | test-cddinvestigator |
