#mvn clean verify -Dcucumber.filter.tags="@PRO_117_ID&V_Statuschange_NewtoUnderInvestigation_AssigntoMe"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_117_ID&V_Statuschange_NewtoUnderInvestigation_Assign
@BHFSGEP-3187
@screenshot

Feature: Project Specific - 117 - ID&V Workflows: Status change from New to Under Investigation via Assign (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from New to Under Investigation via Assign (Single Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New (IDV)" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New (IDV): Key Actions"
    And I do not see field: "Assign"

    Examples:
      | user                 | id | performed by         | search               |
      | test-cddinvestigator | c% | test-cddinvestigator | test-cddinvestigator |

