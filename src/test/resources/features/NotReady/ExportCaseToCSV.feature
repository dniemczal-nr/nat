#mvn clean verify -Dtags="@AWorkflow_37" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@CWorkflow
@Export
Feature: Case Workflow - Export case to CSV file
  User export selected cases to CSV file and save them into Download folder in home directory

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_37
    Scenario Outline: Export Case to CSV
    When I am on Main Menu
    And I open menu item: "<path>"
    And I check more than one not lock case on my cases page
    And I click on Export to csv button on My Cases Page
    Then I am on Main Menu
    And I am logging out

    Examples:
    | path                               |
    | My Work->My Cases->My Active Cases |

