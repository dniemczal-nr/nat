#mvn clean verify -Dtags="@AWorkflow_37" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@UpdateSubject
Feature: Update subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_37
  Scenario Outline: Investigator creates and updates Subject
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked alert on All Alerts Page
    And I click on Subjects icon
    And I click on Create Personal Subject icon
    And I am providing and submitting data for new Subject
      | field              | value               |
      | Last Name          | <subjectName>       |
      | Date Of Birth      | 02/02/1992          |
    And I click on Submit button on New Subject Popup
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    When I am on Main Menu
    And I open menu item: "Source Data->Subjects"
    And I am providing and submitting a search criteria on Subject Search:
      | field           | value            |
      | Subject Name    | <subjectName>    |
    And I open first not locked Subject on the list
    And I enter Date Of Birth to Subject
    And I click on Save on Subject
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Subject Page
    Then I assert field action "<subjectAction>" saved in Subjects Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction          | reason                  | subjectAction    | subjectName      |
      | Create Subject     | Relationship identified | Update Subject   | OtherOneSurename |
