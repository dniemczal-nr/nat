#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_09 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_06
@TC-006

Feature: 01 Smoke - 06 - Manual alert creation via UI

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User can create a manual alert from My Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I fill description: "MANUAL ALERT" type: "<type>" orgunit: "<orgunit>" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "<status>" and description on Manual Alert Details screen
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    #TODO: adjust when resolved https://netreveal.atlassian.net/browse/ISPREYLGEP-91
    @ignore
    @ISPREYLGEP-91
    Examples:
      | user  | status                   | type | orgunit |
      | admin | CC - Under Investigation |      | Dubai   |

    Examples:
      | user  | status              | type | orgunit |
      | admin | Under Investigation |      | Dubai   |
