#mvn clean verify -Dcucumber.filter.tags=@T3_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_01_03
@ignore

Feature: 02 Background - 02 - Create Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare the cases for S&P to be linked
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                |
      | Name              | Create WLM Case Test |
      | Description       | Create Case WLM      |
      | Type/Sub-Type     | WLM                  |
      | Organization Unit | Group                |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"
    And I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |