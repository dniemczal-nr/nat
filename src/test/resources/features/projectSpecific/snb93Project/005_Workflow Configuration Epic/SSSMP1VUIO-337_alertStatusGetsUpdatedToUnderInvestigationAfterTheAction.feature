#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-337 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-337
@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-337-The alert status is updated to 'Under Investigation' after the Assign action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can set the alert in "Under Investigation" status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I assert that Alert status is "<Status1>"

    Examples:
      | users | Action | Status1             |
      | admin | Assign | Under Investigation |
