#mvn clean verify -Dcucumber.filter.tags="@PRO_258_Adverse_Media_Outcome_Activity_Updated_Audit_Log" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_258_Adverse_Media_Outcome_Activity_Updated_Audit_Log
@BHFSGEP-6751
@screenshot

Feature: Project Specific - 258 - Adverse media outcome activity updated in Alert audit log

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Adverse media outcome activity updated in Alert audit log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click on link with text: "Adverse Media Hits"
    Then I see link with title: "Update Adverse Media Investigation Outcome"
    And I see value: "ID" in field: "DataTables_sort_wrapper"
    And I see value: "Name" in field: "DataTables_sort_wrapper"
    And I see value: "CDD Risk" in field: "DataTables_sort_wrapper"
    And I see value: "Adverse Media Outcome" in field: "DataTables_sort_wrapper"
    And I see value: "Main Customer?" in field: "DataTables_sort_wrapper"
    And I click on select check box in row: "1" in table id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable"
    And I click element by id: "CDDBHFS_CustomerAlerts_AdverseMediaHitsCDDBHFS__UpdateAdverseMediaInvestigationOutcome1"
    And I select value: "Relevant" from dropdown list with name: "ADV_MEDIA"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"

    Examples:
      | user  | id                  |
      | admin | CDDRT20220202509513 |