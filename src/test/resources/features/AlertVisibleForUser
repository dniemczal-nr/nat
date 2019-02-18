#mvn clean verify -Dtags="@NetRevealSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal sanity tests - alert visible for user

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal at least one alert visible for user
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
