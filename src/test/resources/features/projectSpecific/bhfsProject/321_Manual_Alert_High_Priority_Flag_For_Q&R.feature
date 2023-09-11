#mvn clean verify -Dcucumber.filter.tags="@PRO_321_Manual_Alert_High_Priority_Flag_For_Q&R" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_321_Manual_Alert_High_Priority_Flag_For_Q&R
@BHFSGEP-3790
@screenshot

Feature: Project Specific - 321 - Manual alert high priority flag for Q&R

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Manual alert high priority flag for Q&R
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "<view>" on All Alerts Page
    Then I see link with title: "Alert Priority"
    When I click element by id: "<attribute>"
    And I select value: "No" from dropdown list with name: "HIGH_PRIORITY"
    And I select value: "Yes" from dropdown list with name: "HIGH_PRIORITY"
    And I select value: "" from dropdown list with name: "HIGH_PRIORITY"
    When I clear and enter value with title: "Yes"
    And I clear and enter value with title: "No"
    And I clear and enter value with title: ""
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from multi-choice dropdown list with name: "STATUS_ID"
    #And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    When I hove over element with title: "Alert Priority"
    And I click element with label: "Add High Priority Flag"
    Then I see notification text: "No items are selected" in: "ab-notification warning"
    When I hove over element with title: "Alert Priority"
    And I click element with label: "Remove High Priority Flag"
    Then I see notification text: "No items are selected" in: "ab-notification warning"
    When I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Alert Priority"
    And I click element with label: "Add High Priority Flag"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    #And I see value: "Yes" in cell: "5" in row: "1" in section id: "EIMBHFS_AlertsSearchResults_interactiveListTable_wrapper"
    And I select value: "Yes" from dropdown list with name: "HIGH_PRIORITY"
    And I click element by id: "Search"
    When I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    And I see text: "High Priority" in: " ACTION_RESOURCE_KEY"
    #And I see value: "High Priority" in cell: "3" in row: "1" in section id: "EIM_AuditLog_Results_interactiveListTable_wrapper"
    And I click element by id: "back"
    And I click element by id: "back"
    When I select multiple available checkbox on all Alerts Page
    And I hove over element with title: "Alert Priority"
    And I click element with label: "Remove High Priority Flag"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    And I see text: "Standard Priority" in: " ACTION_RESOURCE_KEY"
    And I click element by id: "back"
    And I click element by id: "back"
    And I click element by id: "clear"
    When I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    When I click element by id: "clear"
    When I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Yes" from dropdown list with name: "HIGH_PRIORITY"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page

    Examples:
      | user               | id | view               | attribute                                  |
      | test-wlmsupervisor | W% | Watch List Manager | EIMBHFS__AllAlerts_SupplementaryAttributes |