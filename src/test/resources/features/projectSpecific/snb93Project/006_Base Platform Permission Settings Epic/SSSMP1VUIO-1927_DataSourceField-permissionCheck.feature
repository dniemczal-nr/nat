#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1927 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1927
@snb_apps_93_2.00.0
@snb_apps_93_006

Feature: SSSMP1VUIO-1927-Check if all users can access Data Source fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for AML, PO, SSU and Compliance users

#ALL ALERTS SCREEN
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#Searching for SarieMX datasource is enough - it means that dropdown displays values
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Realtime Message ID" column with "<RealtimeMsgID>" value
#Steps below are checking if Interactive Filtering works for this field and if there is a value visible
    And I filter results by "Data source" column with "<DataSource>" value
    And I see any value in field: "AT_DATASOURCE_ID" in row: "1" in section: "SNB_WLM_AlertsSearchResults_interactiveListTable_wrapper"
#MY ALERTS SCREEN - Preparing Alert
    And I select first not locked Alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    And I select value: "<Group>" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<AssignTo>%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Confirmation page
#MY ALERTS SCREEN - Testing
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field       | value        |
      | Date From   | 01/05/2009   |
      | Alert ID    | <alerts>     |
      | Data Source | <DataSource> |
    Then I see any value in field: "AT_DATASOURCE_ID" in row: "1" in section: "SNB_WLM_MyAlertsSearchResults"

    Examples:
      | alerts | users                        | DataSource         | Group                                 | AssignTo                     | RealtimeMsgID       |
      | W%     | aml_investigator             | GenericTransaction | AML Investigator Group                | aml_investigator             | NAT_DM_AML_1_INV    |
      | W%     | aml_supervisor               | GenericTransaction | AML Supervisor Group                  | SNB aml_supervisor           | NAT_DM_AML_1_SUP    |
      | W%     | payment_ops_investigator     | GenericTransaction | Payment Operations Investigator Group | Operations Investigator      | NAT_DM_PO_1_INV     |
      | W%     | payment_ops_supervisor       | GenericTransaction | Payment Operations Supervisor Group   | Operations Supervisor        | NAT_DM_PO_1_SUP     |
      | W%     | ssu_investigator             | GenericTransaction | SSU Investigator Group                | ssu_investigator             | NAT_DM_SSU_1_INV    |
      | W%     | ssu_supervisor               | GenericTransaction | SSU Supervisor Group                  | ssu_supervisor               | NAT_DM_SSU_1_SUP    |
      | W%     | compliance_investigator      | GenericTransaction | Compliance Investigator Group         | compliance_investigator      | NAT_DM_COMPL_1_INV  |
      | W%     | compliance_supervisor        | GenericTransaction | Compliance Supervisor Group           | compliance_supervisor        | NAT_DM_COMPL_1_SUP  |
      | W%     | outgoing_coll_investigator   | BankTrade          | Outgoing Coll Investigator Group      | outgoing_coll_investigator   | NAT_DM_SNBOC_1_INV  |
      | W%     | outgoing_coll_supervisor     | BankTrade          | Outgoing Coll Supervisor Group        | outgoing_coll_supervisor     | INAT_DM_BTOC_1_SUP  |
      | W%     | incoming_coll_investigator   | BankTrade          | Incoming Coll Investigator Group      | incoming_coll_investigator   | %NAT_%              |
      | W%     | inward_lg_investigator       | BankTrade          | Inward LG Investigator Group          | inward_lg_investigator       | %NAT_%              |
      | W%     | import_lc_investigator       | BankTrade          | Import LC Investigator Group          | import_lc_investigator       | ZNAT_DM_AML_1_INV   |
      | W%     | outward_lg_investigator      | BankTrade          | Outward LG Investigator Group         | outward_lg_investigator      | WBANKTRADE#OUTWARDLG |
      | W%     | outward_lg_supervisor        | BankTrade          | Outward LG Supervisor Group           | outward_lg_supervisor        | WBANKTRADE#OUTWARDLG |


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