#mvn clean verify -Dtags="@CWorkflow_27" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@AddNote
Feature: Add Note - Adding note to case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_27
  Scenario Outline: Add Note - Adding note to case - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Active/Inactive      | Active       |
      | Created between from | 01/01/2010   |
    And I check more then one not lock case on all cases page
    And I perform mass action "<action>" on All Cases Page
    And I wait for Add Note Case dialog to be visible
    And I enter note less then max chars to case
    And I click on Save button on Case Note dialog box
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I check more then one not lock case on all cases page
    And I perform mass action "<action>" on All Cases Page
    And I wait for Add Note Case dialog to be visible
    And I add note more then max chars to case
    And I click on Save button on Case Note dialog box
    Then Error validation prompt is displayed on All Cases Page
    #    first alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_1" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    #    second alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type | auditAction   | reason      | path                   | comment                        | performedBy              | action |
      | Case | Add Note      | Other       | Group Work->All Cases  | note less than 4000 characters | Motor Claim Investigator | note   |
