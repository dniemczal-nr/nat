#mvn clean verify -Dcucumber.filter.tags=@T3_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_03
@ignore

Feature: 01 Background - 02 - Create Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create S&P Case for testing purposes
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                |
      | Name              | Create WLM Case Test |
      | Description       | Create Case WLM      |
      | Type/Sub-Type     | Sanctions & PEP      |
      | Organization Unit | ISP-Madrid           |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation L2" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"
    And I assert that Case status is "Under Investigation L2" on Case Details Page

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
      | admin |
      | admin |
      | admin |