#clean verify -Dcucumber.filter.tags=@SNBFeature2 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature2
@screenshot

Feature: 02_investigationRequiredFromEscalationRequested
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Escalation Requested" status and then select Investigation Required from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Transaction Filtering" value
    And I filter results by "Status" column with "New" value
    And I open alert in status "New" on All Alerts Page
    And I select key action type: "Assign"
    And I add and save comment on the Reason and Comment page
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select key action type: "Investigation Required"
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert

    Examples:
      | users |alerts|
      | admin |W%    |
