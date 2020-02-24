#mvn clean verify -Dtags="CWorkflow_36" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Old
Feature: Case Workflow - Add Narrative to Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

    Scenario Outline: Add Narrative to Case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
    And I open first not locked case on All Cases Page
    And I click on Narrative icon on Case Page
    And I enter narrative and click on spell check
    And I confirm prompt and get back to previous window
    And I click on save button on Narrative Page
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out


    Examples:
    | path                   |
    | Group Work->All Cases  |

