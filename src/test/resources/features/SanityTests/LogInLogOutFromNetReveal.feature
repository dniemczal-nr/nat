#mvn clean verify -Dtags="@SanityTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SanityTest
@NetReveal
@NetRevealSanity
@P1
@NoWLM

Feature: Log in and log out from NetReveal

  Background:
    Given I open NetReveal Environment

  Scenario: Log in and log out from NetReveal
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage