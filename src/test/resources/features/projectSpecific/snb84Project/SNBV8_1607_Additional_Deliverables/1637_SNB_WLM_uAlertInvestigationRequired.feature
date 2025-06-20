#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM_uAlertInvestigationRequired

Feature: SNBV8-1637 - Check if Operation Supervisor is able to perform workflow action SNB_WLM_uAlertInvestigationRequired

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I perform workflow action SNB_WLM_uAlertInvestigationRequired using "<user2>" user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Type/Sub-Type   | Operations WLM |
      | Date From       | 01/05/2025     |
      | Active/Inactive | Active         |
      | Status          | New            |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "<username>" from user group "<group>" using Mass Action Assign on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Investigation Required" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page

    Examples:
      | user            | user2         | username                   | group                        | username2             | group2                         |
      | opsinvestigator | opssupervisor | SNB Operations Supervisor* | Operations Supervisory Group | SNB Ops Investigator* | Operations Investigation Group |
