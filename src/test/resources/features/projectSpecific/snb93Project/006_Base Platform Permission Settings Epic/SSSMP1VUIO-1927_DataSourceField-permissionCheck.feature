#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1927 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-1927
@snb_apps_93_2.00.0
@snb_apps_93_006

Feature: SSSMP1VUIO-1927-Check if all users can access Data Source fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for AML, PO, SSU, Compliance and BankTrade users

#ALL ALERTS SCREEN
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | BankTrade          | AT_DATASOURCE_ID    |
      | GenericTransaction | AT_DATASOURCE_ID    |
      | MoneyGram          | AT_DATASOURCE_ID    |
      | PreScreening       | AT_DATASOURCE_ID    |
      | QuickPay           | AT_DATASOURCE_ID    |
      | SARIE              | AT_DATASOURCE_ID    |
      | SWIFT              | AT_DATASOURCE_ID    |
      | SarieMX            | AT_DATASOURCE_ID    |
#MY ALERTS SCREEN - Testing
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I change search view to "Watch List Manager" on All Alerts Page
    Then I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | BankTrade          | AT_DATASOURCE_ID    |
      | GenericTransaction | AT_DATASOURCE_ID    |
      | MoneyGram          | AT_DATASOURCE_ID    |
      | PreScreening       | AT_DATASOURCE_ID    |
      | QuickPay           | AT_DATASOURCE_ID    |
      | SARIE              | AT_DATASOURCE_ID    |
      | SWIFT              | AT_DATASOURCE_ID    |
      | SarieMX            | AT_DATASOURCE_ID    |
    Then I am logging out

    Examples:
      | users                      |
      | aml_investigator           |
      | aml_supervisor             |
      | payment_ops_investigator   |
      | payment_ops_supervisor     |
      | ssu_investigator           |
      | ssu_supervisor             |
      | compliance_investigator    |
      | compliance_supervisor      |
      | outgoing_coll_investigator |
      | outgoing_coll_supervisor   |
      | incoming_coll_investigator |
      | incoming_coll_supervisor   |
      | inward_lg_investigator     |
      | inward_lg_supervisor       |
      | import_lc_investigator     |
      | import_lc_supervisor       |
      | outward_lg_investigator    |
      | outward_lg_supervisor      |
      | export_lc_investigator     |
      | export_lc_supervisor       |
      | prescreening_investigator  |
      | legal_supervisor           |
      | legal_investigator         |
      | prescreening_supervisor    |
      | fraud_investigator         |
      | fraud_supervisor           |
      | payment_operations_aml_ssu_query_user |


  Scenario: Test for Query Team User

#QUERY TEAM ALERT SEARCH
    When I log into NetReveal as "query_user"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
#Searching for SarieMX datasource is enough - it means that dropdown displays values
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Data Source     | GenericTransaction |
#Steps below are checking if Interactive Filtering works for this field and if there is a value visible
    And I filter results by "Data source" column with "GenericTransaction" value
    Then I see any value in field: "AT_DATASOURCE_ID" in row: "1" in section: "SNB_WLM_Query_AlertsSearchResults_interactiveListTable_wrapper"
    Then I am logging out