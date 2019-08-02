#mvn clean verify -Dtags="@SanityLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SanityLogin
@Sanity
@BGL

Feature: NetReveal sanity tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage