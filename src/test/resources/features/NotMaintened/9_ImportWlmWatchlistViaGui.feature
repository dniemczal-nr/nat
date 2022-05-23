#mvn clean verify -Dtags="@9" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@9
@WLM
@DowJones

Feature: 9 Import WLM watchlist via GUI

  @9-1
  @NetReveal
  @P2
  Scenario: 9-1 Import Dow Jones list via GUI
    Given I download Dow Jones test file to "temp/Watchilst.zip" and unzip it into "TestFiles" folder
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I select watchlist file to import from "TestFiles/Watchlist/AutomationDJ/PFA2_201304162200_D.xml" in a "Daily Incremental" mode
    Then I assert that the Dow Jones list is imported successfully
    And I am on Main Menu
    And I log out