#mvn clean verify -Dcucumber.filter.tags="@PRO_123_Revisepermission_for_CDDSupervisor_Investigator"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_123_Revisepermission_for_CDDSupervisor_Investigator
@BHFSGEP-3696
@screenshot

Feature: Project Specific - 123 - Revise permission for CDD Supervisor and CDD Investigator

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Revise permission for CDD Supervisor and CDD Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "<domain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select option value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I see value: "Assign To Me" in field: "textbutton left" in section name: "<key actions>"
    And I see value: "<button>" in field: "textbutton left" in section name: "<key actions>"

    Examples:
      | user                 | id | status id | key actions                      | domain id                 | button |
      | test-cddinvestigator | c% | 1011      | New: Key Actions                 | CDD - Customer Acceptance |        |
      | test-cddinvestigator | c% | 1008      | Under Investigation: Key Actions | CDD - Customer Acceptance |        |
      | test-cddinvestigator | c% | 1011      | New: Key Actions                 | CDD - ODD                 |        |
      | test-cddinvestigator | c% | 1008      | Under Investigation: Key Actions | CDD - ODD                 |        |
      | test-cddsupervisor   | c% | 1011      | New: Key Actions                 | CDD - Customer Acceptance | Assign |
      | test-cddsupervisor   | c% | 1008      | Under Investigation: Key Actions | CDD - Customer Acceptance | Assign |

