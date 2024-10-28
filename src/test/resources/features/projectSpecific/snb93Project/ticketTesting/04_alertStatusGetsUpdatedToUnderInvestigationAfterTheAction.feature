#clean verify -Dcucumber.filter.tags=@SNBFeature4 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature4
@screenshot

Feature: 04_alertStatusGetsUpdatedToUnderInvestigationAfterTheAction
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if after logging in as admin the user can set the alert in "Under Investigation" status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<typeSubType>" value
    And I filter results by "Status" column with "New" value
    And I open alert in status "<Status>" on All Alerts Page
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I assert that Alert status is "<Status1>"

    Examples:
      | users |alerts| typeSubType           | Status | Action  | Status1             |
      | admin |W%    | Transaction filtering | New    | Assign  | Request Information |
