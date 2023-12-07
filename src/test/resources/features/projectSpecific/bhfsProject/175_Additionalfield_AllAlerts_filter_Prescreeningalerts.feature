#mvn clean verify -Dcucumber.filter.tags="@PRO_175_Additionalfield_AllAlerts_filter_Prescreeningalerts" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_175_Additionalfield_AllAlerts_filter_Prescreeningalerts
@BHFSGEP-5166
@screenshot
@WIP
Feature: Project Specific - 175 - Additional field to ‘All Alerts’ to allow users to filter on the search for Pre-screening alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Additional field to ‘All Alerts’ to allow users to filter on the search for Pre-screening alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click element by id: "EIMBHFS_WLMAlertsSearch_CheckReason_tokenised_dropdown_EIMBHFS_AlertsSearch"
    And I select value: "<reason>" from multi-choice dropdown list with name: "WLM_CHECK_REASON"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    Then I see values: "<reason>" in field: " WLM_CHECK_REASON"

    Examples:
      | user  | id | reason       |
      | admin |    | Sanctions    |
      | admin |    | PEPRCA       |
      | admin |    | Prescreening |
      | admin |    | None         |