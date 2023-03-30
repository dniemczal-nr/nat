@all
@common
@P2
@DomainsBAU
Feature: [BAU][P2] Domains Search Details

  Background:
    Given I open environment

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in My Active Alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section name: "My Alerts"
    And I logout from application

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in All Alerts Screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see value: "AML - Employee" in field: "DOMAIN_CODE"
    And I logout from application


  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in My Active Cases
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom"
    And I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click button with label: "Clear"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I see value: "AML - Employee" in column: " DOMAIN_CODE" in row: "1" in section name: "My Cases"
    And I logout from application

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in All Cases Screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
#    And I see value: "AML - Employee" in row: "1" in field with header: "Type / Sub-Type" in section name: "Matching Cases"
    And I see value: "AML - Employee" in column: " DOMAIN_CODE" in row: "1" in section name: "Matching Cases"
    And I logout from application

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in My Minor Group
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "Test Minor Group" to text field: "NAME"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Minor Groups" to call screen
    And I click button with label: "Clear"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I see value: "AML - Employee" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Groups"
    And I logout from application

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in Alerts Dashboard
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "18/10/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "AML - Employee" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application

  @DNBES-13
  Scenario: Domains Search Details - AML - Employee in Cases Dashboard
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "18/10/2021" to text field: "CREATION_DATE_FROM"
    And I select value: "AML - Employee" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I click on tab with label: "List View"
    And I see value: "AML - Employee" in field: " DOMAIN_CODE" in row: "1" in section name: "List View"
    And I logout from application

  @DNBES-13
  Scenario Outline: Domains Search Details - AML - Employee groups
    Then I am on login page
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "AML - Employee" to filter field: "Domain"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section: "Roles"
    And I logout from application

    Examples:
      | user  | group                                          |
      | admin | Prg-NR_Denmark_LC_AML_Employee-DNB             |
      | admin | Prg-NR_Denmark_PB_AML_Employee-DNB             |
      | admin | Prg-NR_Denmark_SME_AML_Employee-DNB            |
#      | admin | Prg-NR_Finland_SME_AML_Employee-DNB            |
#      | admin | Prg-NR_Germany_LC_AML_Employee-DNB             |
#      | admin | Prg-NR_Germany_PB_AML_Employee-DNB             |
#      | admin | Prg-NR_Germany_SME_AML_Employee-DNB            |
#      | admin | Prg-NR_Norway_Eiendom_AML_Employee-DNB         |
#      | admin | Prg-NR_Norway_Livsforsikring_AML_Employee-DNB  |
#      | admin | Prg-NR_Norway_Naeringseiendom_AML_Employee-DNB |
#      | admin | Prg-NR_Norway_PB_AML_Employee-DNB              |
#      | admin | Prg-NR_Norway_PM_AML_Employee-DNB              |
#      | admin | Prg-NR_Norway_SME_AML_Employee-DNB             |
#      | admin | Prg-NR_Norway_Other_AML_Employee-DNB           |
#      | admin | Prg-NR_Shanghai_LC_AML_Employee-DNB            |
#      | admin | Prg-NR_Shanghai_SME_AML_Employee-DNB           |
#      | admin | Prg-NR_Singapore_LC_AML_Employee-DNB           |
#      | admin | Prg-NR_Singapore_PB_AML_Employee-DNB           |
#      | admin | Prg-NR_Singapore_SME_AML_Employee-DNB          |
#      | admin | Prg-NR_Sweden_LC_AML_Employee-DNB              |
#      | admin | Prg-NR_Sweden_PM_AML_Employee-DNB              |
#      | admin | Prg-NR_Sweden_SME_AML_Employee-DNB             |
#      | admin | Prg-NR_UK_LC_AML_Employee-DNB                  |
#      | admin | Prg-NR_UK_PB_AML_Employee-DNB                  |
#      | admin | Prg-NR_USA_LC_AML_Employee-DNB                 |
#      | admin | Prg-NR_USA_PB_AML_Employee-DNB                 |
#      | admin | Prg-NR_Norway_LC_AML_Employee-DNB              |
#      | admin | Prg-NR_Finland_LC_AML_Employee-DNB             |
#      | admin | Prg-NR_Finland_PB_AML_Employee-DNB             |
#      | admin | Prg-NR_Norway_AssetManagement_AML_Employee-DNB |
#      | admin | Prg-NR_Norway_Markets_AML_Employee-DNB         |
#      | admin | Prg-NR_Shanghai_PB_AML_Employee-DNB            |
#      | admin | Prg-NR_Sweden_PB_AML_Employee-DNB              |
#      | admin | Prg-NR_UK_SME_AML_Employee-DNB                 |
#      | admin | Prg-NR_USA_SME_AML_Employee-DNB                |

  @DNBES-13
  Scenario Outline: Domains Search Details - AML - Employee Cases groups
    Then I am on login page
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "AML - Employee" to filter field: "Domain"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section: "Roles"
    And I logout from application

    Examples:
      | user  | group                                           |
      | admin | Prg-NR_Denmark_LC_Case_Employee-DNB             |
      | admin | Prg-NR_Denmark_PB_Case_Employee-DNB             |
      | admin | Prg-NR_Denmark_SME_Case_Employee-DNB            |
#      | admin | Prg-NR_Finland_PB_Case_Employee-DNB             |
#      | admin | Prg-NR_Finland_SME_Case_Employee-DNB            |
#      | admin | Prg-NR_Germany_LC_Case_Employee-DNB             |
#      | admin | Prg-NR_Norway_AssetManagement_Case_Employee-DNB |
#      | admin | Prg-NR_Norway_LC_Case_Employee-DNB              |
#      | admin | Prg-NR_Norway_Markets_Case_Employee-DNB         |
#      | admin | Prg-NR_Norway_Naeringseiendom_Case_Employee-DNB |
#      | admin | Prg-NR_Norway_PB_Case_Employee-DNB              |
#      | admin | Prg-NR_Norway_PM_Case_Employee-DNB              |
#      | admin | Prg-NR_Norway_SME_Case_Employee-DNB             |
#      | admin | Prg-NR_Shanghai_LC_Case_Employee-DNB            |
#      | admin | Prg-NR_Shanghai_PB_Case_Employee-DNB            |
#      | admin | Prg-NR_Singapore_SME_Case_Employee-DNB          |
#      | admin | Prg-NR_Sweden_LC_Case_Employee-DNB              |
#      | admin | Prg-NR_Sweden_PM_Case_Employee-DNB              |
#      | admin | Prg-NR_UK_LC_Case_Employee-DNB                  |
#      | admin | Prg-NR_UK_SME_Case_Employee-DNB                 |
#      | admin | Prg-NR_USA_LC_Case_Employee-DNB                 |
#      | admin | Prg-NR_USA_SME_Case_Employee-DNB                |
#      | admin | Prg-NR_Norway_Livsforsikring_Case_Employee-DNB  |
#      | admin | Prg-NR_Shanghai_SME_Case_Employee-DNB           |
#      | admin | Prg-NR_Germany_SME_Case_Employee-DNB            |
#      | admin | Prg-NR_Norway_Eiendom_Case_Employee-DNB         |
#      | admin | Prg-NR_Singapore_LC_Case_Employee-DNB           |
#      | admin | Prg-NR_Singapore_PB_Case_Employee-DNB           |
#      | admin | Prg-NR_UK_PB_Case_Employee-DNB                  |
#      | admin | Prg-NR_Finland_LC_Case_Employee-DNB             |
#      | admin | Prg-NR_Germany_PB_Case_Employee-DNB             |
#      | admin | Prg-NR_Sweden_PB_Case_Employee-DNB              |
#      | admin | Prg-NR_Sweden_SME_Case_Employee-DNB             |
#      | admin | Prg-NR_USA_PB_Case_Employee-DNB                 |
#      | admin | Prg-NR_Norway_Other_Case_Employee-DNB           |

  @DNBES-13
  Scenario Outline: Domains Search Details - AML - Employee Cases Read Only groups
    Then I am on login page
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "AML - Employee" to filter field: "Domain"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section: "Roles"
    And I logout from application

    Examples:
      | user  | group                                                    |
      | admin | Prg-NR_Norway_Livsforsikring_ReadOnly_Case_Employee-DNB  |
      | admin | Prg-NR_Norway_Markets_ReadOnly_Case_Employee-DNB         |
      | admin | Prg-NR_Norway_Naeringseiendom_ReadOnly_Case_Employee-DNB |
#      | admin | Prg-NR_Norway_Other_ReadOnly_Case_Employee-DNB           |
#      | admin | Prg-NR_Norway_PB_ReadOnly_Case_Employee-DNB              |
#      | admin | Prg-NR_Norway_PM_ReadOnly_Case_Employee-DNB              |
#      | admin | Prg-NR_Norway_SME_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Shanghai_LC_ReadOnly_Case_Employee-DNB            |
#      | admin | Prg-NR_Shanghai_PB_ReadOnly_Case_Employee-DNB            |
#      | admin | Prg-NR_Shanghai_SME_ReadOnly_Case_Employee-DNB           |
#      | admin | Prg-NR_Singapore_LC_ReadOnly_Case_Employee-DNB           |
#      | admin | Prg-NR_Singapore_PB_ReadOnly_Case_Employee-DNB           |
#      | admin | Prg-NR_Singapore_SME_ReadOnly_Case_Employee-DNB          |
#      | admin | Prg-NR_Sweden_LC_ReadOnly_Case_Employee-DNB              |
#      | admin | Prg-NR_Sweden_PB_ReadOnly_Case_Employee-DNB              |
#      | admin | Prg-NR_UK_LC_ReadOnly_Case_Employee-DNB                  |
#      | admin | Prg-NR_UK_PB_ReadOnly_Case_Employee-DNB                  |
#      | admin | Prg-NR_UK_SME_ReadOnly_Case_Employee-DNB                 |
#      | admin | Prg-NR_USA_LC_ReadOnly_Case_Employee-DNB                 |
#      | admin | Prg-NR_USA_PB_ReadOnly_Case_Employee-DNB                 |
#      | admin | Prg-NR_Sweden_PM_ReadOnly_Case_Employee-DNB              |
#      | admin | Prg-NR_Sweden_SME_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_USA_SME_ReadOnly_Case_Employee-DNB                |
#      | admin | Prg-NR_Germany_SME_ReadOnly_Case_Employee-DNB            |
#      | admin | Prg-NR_Denmark_LC_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Denmark_PB_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Denmark_SME_ReadOnly_Case_Employee-DNB            |
#      | admin | Prg-NR_Finland_LC_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Finland_PB_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Finland_SME_ReadOnly_Case_Employee-DNB            |
#      | admin | Prg-NR_Germany_LC_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Germany_PB_ReadOnly_Case_Employee-DNB             |
#      | admin | Prg-NR_Norway_AssetManagement_ReadOnly_Case_Employee-DNB |
#      | admin | Prg-NR_Norway_Eiendom_ReadOnly_Case_Employee-DNB         |
#      | admin | Prg-NR_Norway_LC_ReadOnly_Case_Employee-DNB              |

  @DNBES-200
  @DNBES-296
  Scenario: Domains Search Details - AML investigator role should not be able to create cases on Domains or Org units
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I hove over element with title: "Create New Case"
    And I click element with label: "AML - Suspicious Activity"
    And I see value: "AML - Suspicious Activity" in field: "DOMAIN_CODE"
    And I hove over element with title: "Create New Case"
    And I click element with label: "AML - Manual"
    And I see value: "AML - Manual" in field: "DOMAIN_CODE"
    And I hove over element with title: "Create New Case"
    And I click element with label: "WLM - Sanctions & PEP screening"
    And I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_CODE"
    And I hove over element with title: "Create New Alert"
    And I click element with label: "AML - Manual"
    And I see value: "AML - Manual" in field: "DOMAIN_CODE"
    And I hove over element with title: "Create New Alert"
    And I click element with label: "AML - Suspicious Activity"
    And I see value: "AML - Suspicious Activity" in field: "DOMAIN_CODE"
    And I logout from application

