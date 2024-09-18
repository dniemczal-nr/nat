#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1857_FixAlertStatusInAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1857_FixAlertStatusInAwaitingInformation

Feature: Fix alert status in Awaiting Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix alert status in Awaiting Information test for user
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
          | field           | value          |
          | Type/Sub-Type   | SSU WLM |
          | Date From       | 01/01/2000     |
          | Active/Inactive | Active         |
          | Status          | New            |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "SNB SSU Investigator Test User" user in "SSU Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request Info" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I logout

When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "Bheema SSU Supervisor" user in "SSU Supervisory Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "SSU Supervisor Test User" on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "SNB SSU Investigator Test User" user in "SSU Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "SNB SSU Investigator Test User" on Alert Details Page
    And I logout

  When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Info Received" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    And I logout

    Examples:
      | user1           | user2              |
      | ssuinvestigator | ssusupervisor      |
      | ssuinvestigator | ssusupervisor      |