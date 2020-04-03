#mvn clean verify -Dtags="@CWorkflow_30" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@UnlinkAlertFromCase
Feature: Unlink alert from case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_30
  Scenario Outline: Investigator unlinks alert from case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Date From       | 01/01/2010   |
      | Active/Inactive | Active       |
    And I open first not locked case on All Cases Page
    #First link an alert to the case
    And I click on Entities Icon
    And I click on Current Alerts Tab
    And I click on Link an Alert to the Case button
    And I am providing and submitting a search criteria on Search Alerts:
      | field           | value        |
      | Date From       | 01/01/2010   |
      | Active/Inactive | Active       |
      | Status          | In Progress  |
    And I check "1" not lock alert on all alerts page
    And I perform mass action "link to current case" on All Alerts Page
    And I verify the list of Alert reasons
      | Doubt Present          |
      | Geographical grouping  |
      | Network grouping       |
      | Regrouping of Alerts   |
      | Similar Modus Operandi |
    And I add default comment to Alert Reason key action
    And I click on save button on Alert Reason key action
#    And Success prompt is displayed on Any Page
    #Unlink first listed alert
    And I click on Entities Icon
    And I click on Current Alerts Tab
    And I save Alert ID that is first listed on Current Alerts Page
    And I click on Unlink icon on first listed alert
    And I verify the list of Alert reasons
      | Alert no longer suspicious  |
      | Irrelevant grouping         |
    And I add default comment to Alert Reason key action
    And I click on save button on Alert Reason key action
#    Then Success prompt is displayed on Any Page
    #Check the audit log of alert
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "alertId" on all alerts page
    And I open first not locked alert on All Alerts Page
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
      | fromStatus | toStatus      | keyAction | reason                      | type  |
      | Linked     | In Progress   | Unlink    | Alert no longer suspicious  | Alert |