#mvn clean verify -Dtags="@AWorkflow_12" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@LinkToCase
Feature: AlertWorkflow - Link to New Case Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_12
    Scenario Outline: Link to New Case Action from status - KA
      When I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I am providing and submitting a search criteria on All Alerts:
        | field           | value        |
        | Active/Inactive | Active       |
        | Status          | <fromStatus> |
        | Date From       | 01/01/2005   |
      And I open first not locked alert on All Alerts Page
      And I save Alert ID from alert details page
      And I chose key action "<keyAction>" from the Alert Details Page
      And I verify the list of Alert reasons in Alerts Details:
        |   Doubt present                                |
        |   Alert must be reported                       |
      And I choose option "<reason>" from Reason dropdown on Alert Action Screen
      And I add default comment to Alert Reason key action
      And I perform key action after verification
      And I fill all fields in create new case page:
        | field                | value            |
        | Name                 | Test_name        |
        | Description          | Automatic Test   |
        | Type/Sub-Type        | Personal Motor   |
        | Organization Unit    | Group            |
        | Alternate Identifier | Other_name       |
      And I click on save button on create new case page
      Then Success prompt is displayed on Any Page
      And I assert assigned to field in Case Page "Motor Claim Investigator"
      When I click on Audit Log on Case Detail section on Case Page
      And I pick status "<fromStatusAudit>" from select on Case Audit Log
      And I sort the results of Audit Log by date
      Then I assert field action "<fromStatusAudit>" saved in "Case" Audit Log
      And I sort the results of Audit Log by date
      #And I assert field reason "Further Investigation on Case" saved in "Case" Audit Log
      #And I assert field comment "Creating Case" saved in "Case" Audit Log
      #And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
      #And I assert field status from "No Status" saved in "Case" Audit Log
      And I assert field to status "Under Investigation"saved in "Case" Audit Log
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I am searching for alert with ID "alertid" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      And I wait for result of Audit Log to be visible
      Then I assert field action "<keyAction>" saved in "Alert" Audit Log
      And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
      And I assert field reason "<reason>" saved in "Alert" Audit Log
      And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
      And I assert field to status "<toStatus>"saved in "Alert" Audit Log
      And I assert default field comment saved in "Alert" Audit Log
      And I assert date from Audit Log with date saved to temporary container
      And I am on Main Menu
      And I am logging out

      Examples:
        | fromStatus | toStatus | keyAction         | reason        | fromStatusAudit   |
        | In Progress| Linked   | Link to New Case  | Doubt present | Link to New Case  |

    @AWorkflow_13
    Scenario Outline: Link to New Case Action from in progress - MA
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am providing and submitting a search criteria on All Alerts:
        | field           | value        |
        | Active/Inactive | Active       |
        | Status          | In Progress  |
        | Date From       | 01/01/2005   |
      And I check more then one not lock alert on all alerts page
      And I perform mass action "link to new case" on All Alerts Page
      And I verify the list of Alert reasons in Alerts Details:
        |   Doubt Present                                |
        |   Alert must be Reported                       |
      And I choose option "<reason>" from select in Alert Reason dropdown
      And I add default comment to Alert Reason key action
      And I perform key action after verification
      And I fill all fields in create new case page:
        | field                | value            |
        | Name                 | Test_name        |
        | Description          | Automatic Test   |
        | Type/Sub-Type        | Personal Motor   |
        | Organization Unit    | Group            |
        | Alternate Identifier | Other_name       |
      And I click on save button on create new case page
      Then Success prompt is displayed on Any Page
      And I assert assigned to field in Case Page "Motor Claim Investigator"
      When I click on Audit Log on Case Detail section on Case Page
      And I sort the results of Audit Log by date
      And I pick status "Link to New Case (Mass Action)" from select on Case Audit Log
      Then I assert field action "<fromStatusAudit>" saved in "Case" Audit Log
      #And I assert field reason "Further Investigation on Case" saved in "Case" Audit Log
      #And I assert field comment "Creating Case" saved in "Case" Audit Log
      #And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
      #And I assert field status from "No Status" saved in "Case" Audit Log
      And I assert field to status "Under Investigation"saved in "Case" Audit Log
#    first alert
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alert_1" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      Then I assert field action "<keyAction>" saved in "Alert" Audit Log
      And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
      And I assert field reason "<reason>" saved in "Alert" Audit Log
      And I assert default field comment saved in "Alert" Audit Log
      And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
      And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
      And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    #    second alert
      When I am on Main Menu
      And I open menu item: "<path>"
      And I am searching for alert with ID "alert_2" on all alerts page
      And I open first alert in All Alerts Page
      And I click on Audit Log on Alert Detail section
      And I sort the results of Audit Log by date
      Then I assert field action "<keyAction>" saved in "Alert" Audit Log
      And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
      And I assert field reason "<reason>" saved in "Alert" Audit Log
      And I assert default field comment saved in "Alert" Audit Log
      And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
      And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
      And I assert field to status "<toStatus>"saved in "Alert" Audit Log
      Then I am on Main Menu
      And I am logging out

      Examples:
        | fromStatus   | fromStatusAudit  | toStatus | keyAction        | reason        | performedBy              | path                   |
        | In Progress  | Link to New Case | Linked   | Link to New Case | Doubt Present | Motor Claim Investigator | Group Work->All Alerts |
