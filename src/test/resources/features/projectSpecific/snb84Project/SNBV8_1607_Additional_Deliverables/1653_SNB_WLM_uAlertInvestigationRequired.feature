#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM_uAlertInvestigationRequired

Feature: Check if Operation Supervisor is able to perform workflow action SNB_WLM_uAlertInvestigationRequired

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I perform workflow action SNB_WLM_uAlertInvestigationRequired using user: "<user>"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Type/Sub-Type   | Operations WLM |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Active         |
      | Status          | New            |
    And I am getting Alert ID from first Alert on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "System User" from user group "Operations Supervisory Group" using Mass Action Assign on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "SNB Operations Supervisor Test User" from user group "Operations Supervisory Group" using Mass Action Assign on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Investigation Required" on Alert Details Page
    And I click save on Alert Details Page
    Then I assert that Alert status is "New" on Alert Details Page

    Examples:
      | user          |
      | opssupervisor |