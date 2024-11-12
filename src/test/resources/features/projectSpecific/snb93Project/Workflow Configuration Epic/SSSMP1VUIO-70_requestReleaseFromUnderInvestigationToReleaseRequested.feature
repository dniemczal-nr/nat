#clean verify -Dcucumber.filter.tags=@SNBFeature1 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-70
@snb_apps_93_1.0.0
@screenshot
@PermissionTest

Feature: SSSMP1VUIO-70-Request to change status from 'Under Investigation' to 'Release Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Under Investigation" status and then select "Request Release" from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Confirmation page

    Examples:
      | users | Action | Action1         |
      | admin | Assign | Request Release |
