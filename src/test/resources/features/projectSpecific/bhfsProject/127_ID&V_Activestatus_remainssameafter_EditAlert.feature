#mvn clean verify -Dcucumber.filter.tags="@PRO_127_ID&V_Activestatus_remainssameafter_EditAlert"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_127_ID&V_Activestatus_remainssameafter_EditAlert
@BHFSGEP-3190
@screenshot

Feature: Project Specific - 127 - ID&V Workflows: Active status remains same after 'Edit Alert' action as CDD Investigator

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Active status remains same after 'Edit Alert' action as CDD Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select multiple available checkbox on all Alerts Page
    Then I do not see button with label: "Assign"
    When I select the first not locked alert on All Alerts Page
    And I click element by text: "Due Date"
    And I select today date in alert details for field: "Today"
    And I click element by text: "Save"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "Save" in: " ACTION_RESOURCE_KEY"
    And I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Action | Performed By   | Status Before | Status After |
      | Save   | <performed by> | New (IDV)     | <status id>  |

    Examples:
      | user                 | id | performed by         | status id                 |
      | test-cddinvestigator | c% | test-cddinvestigator | New (IDV)                 |
      | test-cddinvestigator | c% | test-cddinvestigator | Under Investigation (IDV) |
      | test-cddinvestigator | c% | test-cddinvestigator | Recommend to Pass         |
      | test-cddinvestigator | c% | test-cddinvestigator | Recommend to Fail         |
