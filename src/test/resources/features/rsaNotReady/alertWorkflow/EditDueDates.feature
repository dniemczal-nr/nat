#mvn clean verify -Dtags="@AWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@EditDueDate
Feature: Edit Due Date

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_38
  Scenario Outline: Edit Due Date
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
    | field           | value        |
    | Active/Inactive | Active       |
    | Date From       | 01/01/2005   |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I fill due date with value on Alert Detail page
      | field           | value        |
      | dueDate         | 11/12/2021   |
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | keyAction       | reason          | comment                |
      | Alert | Update Alert    | Update required | Alert due date updated |
