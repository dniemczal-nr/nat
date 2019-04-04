#mvn clean verify -Dtags="@DowJones" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@DowJones
@P2
Feature: NetReveal Dow Jones import via GUI  tests

  Background:
    Given I download Dow Jones test file to "temp/Watchilst.zip" and unzip it into "TestFiles" folder
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"

  Scenario: A test for importing Dow Jones
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I select watchlist file to import from "TestFiles/Watchlist/AutomationDJ/PFA2_201304162200_D.xml" in a "Daily Incremental" mode
    Then The Dow Jones was imported successfully
