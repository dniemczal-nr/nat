#mvn clean verify -Dtags="@AWorkflow_05" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@CloseNotFraud
Feature: Alert Workflow - Close Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_05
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
      |  Claim legitimate          |
      |  Suspicious (Close Anyway) |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<action>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert default field comment saved in "Alert" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | toStatus               | keyAction           | reason               | action            |
      | Triage     | Closed Not Fraud       | Close Not Fraud     | Claim legitimate     | Close (Not Fraud) |

  @AWorkflow_06
  Scenario Outline: Close Action from In Progress status
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I save Alert ID from alert details page
    And I click on "<keyAction>" key action on Alert Details
    And I verify the list of Alert reasons in Alerts Details:
      |  Claim legitimate          |
      |  Suspicious (Close Anyway) |
    And I choose option "<reason>" from select in Alert Reason dropdown
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    Then I assert field action "<action>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert default field comment saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | fromStatus    | toStatus          | keyAction        |  reason           | path                   | action            |
      | Alert | In Progress   | Closed Not Fraud  | Close Not Fraud  |  Claim legitimate | Group Work->All Alerts | Close (Not Fraud) |