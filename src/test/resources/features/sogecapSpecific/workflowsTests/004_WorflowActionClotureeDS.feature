#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_004_WFClotureeDS
@screenshot

Feature: Sogecap Specific - 004 - Workflow Action Clôturée DS - Verify if action  Clôturée DS working properly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Alert Statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I am searching for all alerts in status "Under investigation" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Under investigation" on Alert Details Page
    When I select key action "Close declared" on Alert Details Page


    Examples:
      | user              |
      | test_analyste_lab |