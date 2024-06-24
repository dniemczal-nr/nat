
#mvn clean verify -Dcucumber.filter.tags="@ImportWlmConfig" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@preConfig
@ImportWlmConfig
@WIP

Feature: Watchlist Manager Standard List Rebuild indexes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Creating RBI admin
    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
#    And I click element by id: "sys_norm_section_RuleSetListNEsys_norm_button_RuleSetsImport1"
#    And I upload Text Normalization configuration
#    And I click element by id: "Import Now_spanicon"
#    And I assert that Workflow completion success message is visible on Confirmation page
    And I set connection with 1 BATCH server
    And I set conn

    Examples:
      | user      |
      | admin     |


