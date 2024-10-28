#clean verify -Dcucumber.filter.tags=@SNBFeature1 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature1
@screenshot

Feature: 01_requestReleaseFromUnderInvestigationToReleaseRequested
    Background:
      Given I open NetReveal Environment
      Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Under Investigation" status and then select "Request Release" from key actions menu
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am searching for alert with ID "<alerts>" on all alerts page
        And I filter results by "Type/Sub-Type" column with "<typeSubType>" value
        And I filter results by "Status" column with "<Status>" value
        And I open alert in status "New" on All Alerts Page
        And I select key action type: "<Action>"
        And I add and save comment on the Reason and Comment page
        And I select key action type: "<Action1>"
        And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Workflow completion success message is visible on Confirmation page

        Examples:
          | users |alerts| typeSubType           | Status | Action  | Action1         |
          | admin |W%    | Transaction filtering | New    | Assign  | Request Release |
