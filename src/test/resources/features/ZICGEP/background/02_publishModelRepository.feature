#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@PublishModelRepository

Feature: Publish model to Processing group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I publish model to Processing Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I wait here for: "5" seconds
    And I Create Snapshot and remember model name on Model Repository Page
    And I wait here for: "5" seconds
    Then I publish Processing Group with remembered model from first row in 3 tries with a break of 5 min between them on Model Repository Page
    And I wait here for: "5" seconds
    And I assert that Workflow completion success message is visible on Model Repository Page

    Examples:
      | user  |
      | test_fcrs_superadmin |