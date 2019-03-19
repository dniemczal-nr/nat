#mvn clean verify -Dtags="@DowJones" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@DowJones
@P2
Feature: NetReveal Dow Jones import via GUI  tests

  Background:
    Given I download Dow Jones test file to "temp/Watchilst.zip"
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"

  Scenario: A test for importing Dow Jones
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I Select watchlist file to import from "TestFiles/Watchlist/DJ/PFA2_201304162200_D.xml" in a "MERGE"mode
    Then The result list section should contain records from the imported file
