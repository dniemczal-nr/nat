#mvn clean verify -Dtags="@SanityTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SanityTest
@NetReveal
@NetRevealCasa
@NetRevealSanity
@P1
@NoWLM

Feature: NetReveal sanity tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage