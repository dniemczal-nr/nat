#mvn clean verify -Dcucumber.filter.tags="@22_Unlink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@AmlSa
@AmlSaAlerts
@22_Unlink

Feature: AML - 022 - Alert - Unlink an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can unlink an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/01/2000 |
      | Active/Inactive | Active     |
      | Status          | Linked     |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Unlink" on Alert Details Page
    And I continue unlinking action on Alert Details Page
    Then I assert that Alert status is "To be Escalated to Case" on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |