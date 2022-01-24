#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@AmlSa
@AmlSaAlerts
@01_CreateAlert

Feature: AML - 001 - Alert - Create an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Assignment        | <user>                    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | BEST                      |
      | Organization Unit | Head Office               |
      | Score             | 55                        |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Assigned" on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |