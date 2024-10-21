#mvn clean verify -Dcucumber.filter.tags="@37_RemoveTask" -Dbrowser=chrome -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@37_RemoveTask
@TESTAUTOAI-714

Feature: WLM - S&P - 037 - Case - Remove Task from existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Remove Task from existing Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Sanctions & PEP        |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    When I navigate to "Tasks" tab on Case Details Page
    And I add a Task if there is no Task added on Case Details Page
    Then I assert that new Task is created on Case Details Page
    When I delete first task using trash icon on Case Details Page
    Then I assert that task is deleted on Case Details Page

    Examples:
      | user  |
      | admin |