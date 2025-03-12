#mvn clean verify -Dcucumber.filter.tags=@IspPublishModelRepository -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@technical
@IspPublishModelRepository

  Feature: Publish model to Processing group

  Background:
    Given I open NetReveal Environment

  Scenario: I publish model to Processing Group
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I Create Snapshot and remember model name on Model Repository Page
    Then I publish Processing Group with remembered model from first row on Model Repository Page
    And I assert that Workflow completion success message is visible on Model Repository Page