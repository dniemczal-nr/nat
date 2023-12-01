#mvn clean verify -Dtags="@CSSWorkflowFull" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44


@CSSWorkflowFull

Feature: CSS User Activation Helper

  Background:
    Given I open NetReveal Environment

  Scenario: User needed for CSS sanity is active

    When I log into NetReveal as "admin"
    And I am on Main Menu
    Then I open menu item: "Administration->Authentication->Users"
    And I check if the "qa_l1_css_investigator" is active
    And I am on Main Menu
    And I log out