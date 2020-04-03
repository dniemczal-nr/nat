#mvn clean verify -Dtags="@CWorkflow_19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@AddNote
Feature: Add Note - Adding note to selected subjects on case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_19
  Scenario Outline: Add Note - Adding note to subject on case - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I open first Case on My Cases Page
    And I click on Subjects icon on Case Details Page
# Add 2 new subjects
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                |
      | Name                    | CompanyName          |
      | Date Of Incorporation   | 01/01/1990           |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                |
      | Name                    | CompanyName          |
      | Date Of Incorporation   | 01/01/1990           |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    And I check more then one not lock subjects on cases page
    And I perform mass action "note" on Subject Case Page
    And I wait for Add Note Case dialog to be visible on Subjects
    And I enter note less then max chars to case on Subjects
    And I click on Save button on Case Note dialog box on Subject
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    #    ERROR
    And I check more then one not lock subjects on cases page
    And I perform mass action "note" on Subject Case Page
    And I wait for Add Note Case dialog to be visible on Subjects
    And I add note more then max chars to case on Subjects
    And I click on Save button on Case Note dialog box on Subject
    Then Error validation prompt is displayed on All Cases Page
    When I open first not locked Subject on the list
    And I click on Audit Log on Subject Page
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type    | auditAction   | reason      | path                              | comment                              | performedBy              | subjectAction | subjectComment                       |
      | Subject | Add Note      | All         | My Work->My Cases->My Active Cases| Note is added to selected Subject(s) | Motor Claim Investigator            | Add Note      | Note is added to selected Subject(s) |
