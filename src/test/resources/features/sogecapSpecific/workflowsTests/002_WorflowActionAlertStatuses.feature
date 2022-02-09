#mvn clean verify -Dcucumber.filter.tags="@SOG_002_WAAlertStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_002_WFAlertStatuses
@screenshot

Feature: Sogecap Specific - 002 - Workflow Action Alert Statuses - Verify if workflow action Alert Statuses is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Alert Statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    Then I assert that status selection contain status "Nouvelle Alerte" on All Alerts Page
    And I assert that status selection contain status "En cours d'examen" on All Alerts Page
    And I assert that status selection contain status "Clôturée lettre procureur" on All Alerts Page
    And I assert that status selection contain status "Clôturée DS" on All Alerts Page
    And I assert that status selection contain status "Clôturée mise sous surveillance" on All Alerts Page
    And I assert that status selection contain status "Clôturée sans suite" on All Alerts Page

    Examples:
      | user              |
      | test_analyste_lab |