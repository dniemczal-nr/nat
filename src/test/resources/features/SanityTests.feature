#mvn clean verify -Dtags="@NetRevealSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal sanity tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage