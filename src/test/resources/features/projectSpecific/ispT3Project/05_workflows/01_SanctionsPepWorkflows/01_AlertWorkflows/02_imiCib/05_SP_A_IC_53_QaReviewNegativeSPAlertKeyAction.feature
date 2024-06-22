#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_53 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_53
  #  DEL-07 Chapter: 2.5.3.10 negative - Cannot be qa reviewed twice
  # Can be done by NM QA Team

Feature: 05 SP Alert IC Workflows - 53 - QA Review (negative) S&P alerts (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking QA Review is unavailable for alert already QAed
    When I log into NetReveal as "<user>"
    And I read the alert ID from the file "qaReview.txt"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    Then I assert that Alert status is "Released L1"
    And I assert that "QA Review" action is absent or not clickable

    Examples:
      | user                    |
      | 0306900871_nm_qa_team_2 |
