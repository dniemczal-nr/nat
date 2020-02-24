#mvn clean verify -Dtags="@AWorkflow_105" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@Old
Feature: Alert Workflow - Close(Not Fraud) Action from Triage status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_104
  Scenario Outline: Close(Not Fraud) Action from Triage status
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I verify the list of Alert reasons in Alerts Details:
      |   Data/Indicator Issue     |
      |   Low Priority             |
      |   No Interest              |
      |   Not Actionable           |
      |   Withdraw/Denied Claim    |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus | toStatus               | keyAction | reason               |
      | Alert | Triage     | Closed Non-Suspicious  | Close     |Data/Indicator Issue  |

  @AWorkflow_105
  Scenario Outline: Close(Not Fraud) Action from In Progress status
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first alert in All Alerts Page
    And I save Alert ID from alert details page
    And I click on "<keyAction>" key action on Alert Details
    And I verify the list of Alert reasons in Alerts Details:
      |   Data/Indicator Issue     |
      |   Low Priority             |
      |   No Interest              |
      |   Not Actionable           |
      |   Withdraw/Denied Claim    |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus    | toStatus               | keyAction   |  reason           | path                   |
      | Alert | In Progress   | Closed Non-Suspicious  | Close       |  No Interest      | Group Work->All Alerts |