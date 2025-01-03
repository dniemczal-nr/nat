#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-608 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@snb_apps_93
@SSSMP1VUIO-608
@AllAlertsScreenCheck

Feature: SSSMP1VUIO-608-Ensure Matching Alerts Section Displays Statuses for Escalation Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify search criteria and matching result on My Active Alerts screen
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                |
      | Date From       | 01/01/2005           |
      | Alert ID        | %W%                  |
      | Active/Inactive | Active               |
      | Status          | Escalation Requested |
    And I scroll to element with id: "SNB_WLM_AlertsSearchResults"
    And I see values: "Escalation Requested" in field: "STATUS_CODE sorting_1"

    Examples:
      | users |
      | admin |