#mvn clean verify -Dtags="@SanityTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealAxa
@NetRevealSanity
@SanityTest
@P1
@NoWLM

Feature: NetReveal sanity tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal as "admin_at"
    And I log out
    Then I am on the NetReveal LoginPage