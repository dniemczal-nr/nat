#mvn clean verify -Dtags="@AWorkflow_35" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@LinkSubject
Feature: Link another subject

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_35
  Scenario Outline: Investigator links subject to alert
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I open first not locked alert on All Alerts Page
    And I click on Subjects icon
    And I click on Link Another Subject icon
    And I am providing and submitting a search criteria on Subject Search:
      | field           | value        |
      | Subject Name    | %a%          |
    And I check "1" not lock subject on search subjects page
    And I click on Link Subject to Current Alert icon
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert that status did not changed
    And I assert field comment "Linked Subject" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | keyAction                         | reason                  |
      | Link an Subject to Current Alert  | Relationship Identified |
