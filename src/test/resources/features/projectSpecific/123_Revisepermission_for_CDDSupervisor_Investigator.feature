#mvn clean verify -Dcucumber.filter.tags="@PRO_123_Revisepermission_for_CDDSupervisor_Investigator" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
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
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page

    Examples:
      | user                 | id | performed by         | search               |
      | test-cddinvestigator | c% | test-cddinvestigator | test-cddinvestigator |
