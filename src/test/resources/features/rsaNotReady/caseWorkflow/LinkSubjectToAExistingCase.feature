#mvn clean verify -Dtags="@CWorkflow_19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@LinkSubject
Feature: Link subjects - Link subjects with existing case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_17
  Scenario Outline: Link subjects - Link subjects with existing case - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I open first Case on My Cases Page
    And I click on Subjects icon on Case Details Page
# Add 2 new subjects
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                      |
      | Name                    | LinkSubjectToExistingCase  |
      | Date Of Incorporation   | 01/01/1990                 |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    When I click on Create Corporate Subject icon
    And I am providing and submitting data for new Subject
      | field                   | value                     |
      | Name                    | LinkSubjectToExistingCase |
      | Date Of Incorporation   | 01/01/1990                |
    And I click on Submit button on New Subject Popup
    Then Success prompt is displayed on Any Page
    And I check more then one not lock subjects on cases page
    And I perform mass action "<action>" on Subject Case Page
    And I am providing and submitting a search criteria on Select Cases:
      | field                | value        |
      | Created between from | 01/01/2010   |
    And I select first not locked case on Select Cases Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | type | auditAction                     | reason                 | path                              | comment         | performedBy              | action               |
      | Case | Link Subject(s) to Existing Case| Relationship identified| My Work->My Cases->My Active Cases| Linked Subject  | Motor Claim Investigator | link subject to case |

  @CWorkflow_23
  Scenario Outline: Link subject - Link subjects with existing case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I open first Case on My Cases Page
    And I click on Subjects icon on Case Details Page
# Link another subject
    And I click on Link Another Subject icon
    And I am providing and submitting a search criteria on Subject Search:
      | field           | value            |
      | Subject Name    | <subjectName>    |
    And I check "1" not lock subject on search subjects page
    And I perform mass action "link subject to current case" on Subject Case Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | subjectName   | type | auditAction                     | reason                 | path                              | comment         | performedBy              | action               |
      | %a%           | Case | Link Subject(s) to Current Case | Relationship identified| My Work->My Cases->My Active Cases| Linked Subject  | Motor Claim Investigator | link subject to case |
