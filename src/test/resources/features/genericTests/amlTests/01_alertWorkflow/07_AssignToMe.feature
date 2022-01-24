#mvn clean verify -Dcucumber.filter.tags="@07_AssignToMe" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

  #todo-not fully ready yet

@AmlSa
@AmlSaAlerts
@07_AssignToMe

Feature: AML - 007 - Alert - Assign an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can assign Alert to him using hyperlink
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/01/2000 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I assign first not locked Alert to me (using hyperlink) on Alert Details Page
    Then I assert that Alert status is "Assigned" on Alert Details Page
    When I make sure that information about assignment is visible on Alert Details Page
    Then I assert that Alert is assigned to user "<user>" on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |