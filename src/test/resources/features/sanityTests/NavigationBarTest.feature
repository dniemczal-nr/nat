#mvn clean verify -Dtags="@NavBarTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@NetRevealSanity
@SanityTest
Feature: Test of the navigation bar functionality

  Background:
    Given I open NetReveal Environment

  Scenario: Base sanity test validation of navigation bar sections
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I am logging out

  Scenario: Verification of visible fields in navigation bar
    When I log into NetReveal as "admin"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                               | status  |
      | Group Work->All Alerts                 | visible |
      | Administration->Authentication->Users  | visible |
      | Administration->Authentication->Groups | visible |
    And I am logging out