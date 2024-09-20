#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  # covered by @SNBv8_1752 - irrelevant

Feature: Check if Operation Supervisor is able to perform workflow action SNB_WLM_uEscalateToSanctions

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
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "SNB Operations Supervisor*" from user group "Operations Supervisory Group" using Mass Action Assign on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Escalate To Sanctions" on Alert Details Page
    And I search and select for "SNB Sanctions Investigator*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page

    Examples:
      | user          |
      # 5x times to provide Sanctions WLM alerts - temporary solution TO DO
      | opssupervisor |
#      | opssupervisor |
#      | opssupervisor |
#      | opssupervisor |
#      | opssupervisor |