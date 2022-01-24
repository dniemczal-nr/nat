#mvn clean verify -Dcucumber.filter.tags="@02_EditAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@AmlSa
@AmlSaAlerts
@02_EditAlert

Feature: AML - 002 - Alert - Edit an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can edit an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                   |
      | Date From       | 01/01/2000              |
      | Active/Inactive | Active                  |
      | Status          | To be Escalated to Case |
      | source          | MANUAL                  |
    And I select the first not locked alert on All Alerts Page
    And I edit Alert "description" field on Alert Details Page
    And I edit Alert "due date" field on Alert Details Page
    Then I assert that "description" field contains data entered during edition on Alert Details Page
    Then I assert that "due date" field contains data entered during edition on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |