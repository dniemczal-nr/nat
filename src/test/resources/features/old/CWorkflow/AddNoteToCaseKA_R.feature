#mvn clean verify -Dtags="@AWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@Old
Feature: Add Note - Adding note to case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @CWorkflow_119
  Scenario Outline: Add Note - Adding note to case - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Active/Inactive      | Active       |
      | Created between from | 01/01/2010   |
    And I click on search at All Cases
    And I open first not locked case on All Cases Page
    And I click on Attach New Note To Selected Case icon
    And I wait for Add Note Case dialog to be visible
    And I enter note less then max chars to case
    And I click on Save button on Case Note dialog box
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I click on Attach New Note To Selected Case icon
    And I wait for Add Note Case dialog to be visible
    And I add note more then max chars to case
    And I click on Save button on Case Note dialog box
    Then Error validation prompt is displayed on All Cases Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
#    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type | keyAction   | reason   | comment                        | performedBy       |
      | Case | Add Note    | Other    | note less than 4000 characters | admin lastname    |
