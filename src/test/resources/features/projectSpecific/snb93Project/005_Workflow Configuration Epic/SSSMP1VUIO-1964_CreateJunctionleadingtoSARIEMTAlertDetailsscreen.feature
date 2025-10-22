#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1967 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1967
@snb_apps_93_2.01.0
@snb_apps_93_003

Feature:: SSSMP1VUIO-1964 - Check junction behavior in main alert search screens for MT DataSources only

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Ensure correct junction behavior for MT alerts in All Alerts and My Alerts screens

  #All alerts screen test
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Data Source     | <DataSource> |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | <Text1>        |
      | Parsed Fields: |
#Preparing Alert for My Alerts screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I select first not locked Alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
#My alerts screen test
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field       | value        |
      | Date From   | 01/05/2009   |
      | Data Source | <DataSource> |
    And I select the first available alert on My Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | <Text1>        |
      | Parsed Fields: |



    Examples:
      | DataSource         | Text1                  |
      | GenericTransaction | Complete GT Message    |
      | SarieMX            | Complete GT Message    |
      | SWIFT              | Complete SWIFT Message |
      | SARIE              | Complete SWIFT Message |
