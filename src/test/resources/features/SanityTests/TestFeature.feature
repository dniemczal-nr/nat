#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test
@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal test

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"

  Scenario: Test
    When I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    Then In Alert Date Between in From I see yesterday date
