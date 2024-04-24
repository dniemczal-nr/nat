#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_11 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_11
  #  2.3.3.12 NEGATIVE
    # TODO QA FLAG on Alert Details screen


Feature: 05 Workflows - 11 - QA Review (negative) S&P alerts (key action)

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
      | user  |
      | admin |
