#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_01
  #  DEL-07 Chapter: 2.6.3.1
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 01 - Create a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can create a case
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

    Examples:
      | user                        |
      | 0306900871_nm_l2_fiuac_ho_1 |
