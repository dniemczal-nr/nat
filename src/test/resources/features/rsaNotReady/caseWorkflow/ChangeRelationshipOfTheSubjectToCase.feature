#mvn clean verify -Dtags="@CWorkflow_25" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@ChangeRelation
Feature: Change Relationship of the subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_24
  Scenario Outline: Change Relationship of the subject
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked case on All Cases Page
    And I click on Subjects icon on Case Details Page
    And I click on Create Personal Subject icon
    And I am providing and submitting data for new Subject
      | field              | value               |
      | Last Name          | <subjectName>       |
      | Date Of Birth      | 02/02/1992          |
    And I click on Submit button on New Subject Popup
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
    And I click on change relationship button on Case Subject Page
    And I change relationship on "Abandoned" of Subject and Case Subject Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | keyAction                                   | reason               | subjectName         | comment        |
      | Case  | Change relationship type of Subject to Case | Relationship Changed | ChangedRelationship | Link from Case |
