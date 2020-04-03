#mvn clean verify -Dtags="@AWorkflow_15" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@AWorkflow
@AssignToMe
Feature: Alert Workflow - Send Action for Investigation from status Triage

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_15
  Scenario Outline: Accept Action from status Triage
    When I am on Main Menu
    Then I open menu item: "<path>"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    Then I open first available alert
    And I save Alert ID from alert details page
    When I select key action "<keyAction>" on Alert Details Page
    And I verify the list of Alert reasons in Alerts Details:
      | Document is Suspicious         |
      | High financial exposure        |
      | Intel on the network           |
      | Network Suspicion              |
      | Previous Frauds on network     |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I save date to CommonContainer
    And Success prompt is visible on Any Page
    And I am on Main Menu
    And I open menu item: "<path>"
    Then I search for alert with ID "saved" on All Alerts page
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus| toStatus            | keyAction              | reason                 | path                   |
      | Alert | Triage    | Awaiting Allocation | Send to Investigation  | Document is Suspicious | Group Work->All Alerts |


