#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1857_2_FixAlertStatusInAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1900_Fix CustomerPEPStatusFieldOnAllAlertsScreen

Feature: Fix Customer PEP status field on All Alerts Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix Customer PEP status field on All Alerts Screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Active         |
      | Status          | Reopened       |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request Info" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I logout

    Examples:
      | user  |
      | admin |