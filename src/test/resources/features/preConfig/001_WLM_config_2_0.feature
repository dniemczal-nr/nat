#mvn clean verify -Dcucumber.filter.tags="@ImportWlmConfig" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@preConfig
@ImportWlmConfig
@ImportWlmConfig20

Feature: Import WLM Configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import WLM ES Business Configuration 7.2 -> 9.2
    When I log into NetReveal as "<user>"
    And I set connection with App server
    And I set SFTP Channel connection with App server
    And I upload SQL config files to App server
    And I execute 5 SQL script via bash
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload Filtering Import 92 WLM config file
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I execute 6 SQL script via bash
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload Filtering Config 92 IBL WLM config file
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload Filtering Config 92 IBL Post WLM config file
    And I upload 92 WLM config merge file part 1
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page

    Examples:
      | user      |
      | admin     |


