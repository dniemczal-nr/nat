#mvn clean verify -Dcucumber.filter.tags="@GEN_028_LinkCardsToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_028_LinkCardsToCurrentAlert

Feature: Permissions - 028 - Alert - Link Card(s) To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link card(s) to current alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I select first available Card checkbox on Cards Page
    And I link Card to current Alert on Card Details Page (Mass Action)
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Cards" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Card is present on Alert Details Page
    When I select remembered Card on Alert Details Page
    And I navigate to "Alerts" tab on Card Details Page
    Then I assert that Alert with remembered id is present on Card Details Page

    Examples:
      | user  |
      | admin |