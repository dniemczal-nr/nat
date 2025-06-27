#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-608 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@snb_apps_93
@SSSMP1VUIO-608
@AllAlertsScreenCheck
@snb_apps_93_003

Feature: SSSMP1VUIO-608-Ensure Matching Alerts Section Displays Statuses for Escalation Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify search criteria and matching result on My Active Alerts screen
  #Move some alerts to Escalation Requested status for the next step
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
  #Execute Assign
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Escalation
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
  #Check that Escalation Requested status displays correctly in Matching Alerts
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                |
      | Date From       | 01/01/2005           |
      | Active/Inactive | Active               |
      | Status          | Escalation Requested |
    And I scroll to element with id: "SNB_WLM_AlertsSearchResults"
    And I clear filtering in "Type/Sub-Type" column
    And I clear filtering in "Status" column
#    And I filter results by "Type/Sub-Type" column with "" value
#    And I filter results by "Status" column with "" value
    And I see values: "Escalation Requested" in field: "STATUS_CODE"


    Examples:
      | users |
      | admin |