#mvn clean verify -Dcucumber.filter.tags="@01_AmlCreateCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@01_AmlCreateCase

Feature: AML - Permissions - 01 - Case - Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create case from menu item
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Create Case Test          |
      | Description       | Beast Create Case         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |

  Scenario Outline: Checking if user with permissions can create case from create case button
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I click create case button on My Cases page
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Create Case Test          |
      | Description       | Beast Create Case         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |