#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@ZIC_PublishModelRepository

Feature: Publish model to Processing group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I publish model to Processing Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I create Snapshot with name "BEAST Snapshot" and remember model name on Model Repository Page
    Then I publish first Processing Group choosing remembered model on Model Repository Page
    And I assert that Workflow completion success message is visible on Model Repository Page

    Examples:
      | user  |
      | admin |