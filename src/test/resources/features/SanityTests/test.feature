#mvn clean verify -Dtags="@test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@test

Feature: Feature title

  Background:
    Given I open NetReveal Environment

  Scenario: Scenario title 1
    When I log into NetReveal as "admin"
    And I assert that Customer status is: "asd"
    And I am on Main Menu
    And I am logging out

  Scenario: Scenario title 12
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I am logging out

  Scenario: Scenario title 13
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I assert that Customer status is: "asd"
    And I am logging out