#mvn clean verify -Dcucumber.filter.tags=@T3_00_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_00_05

Feature: 00 Sanity - 05 - Assign an S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value     |
      | Alert ID               | C%        |
      | Active/Inactive        | Active    |
      | Status                 | New       |
      | Type/Sub-Type          | CDD - ODD |
      | Customer Source Ref Id | WRKFLW%   |
    And I wait here for: "5" seconds
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "<status>"

    Examples:
      | user  | status              |
      | admin | Under investigation |


