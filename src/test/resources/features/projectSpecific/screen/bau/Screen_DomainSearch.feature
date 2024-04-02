@all
@screen
@P2
@DomainsBAU
Feature: [BAU][P2] Screen BAU - Domains Search Details

  Background:
    Given I open environment

  @DNBES-13
  Scenario: [DNBES-13] AML - Employee in My Minor Group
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
    Then I see value: "AML - Employee" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Groups"
    And I logout from application

  @DNBES-13
  Scenario: [DNBES-13] AML - Employee in Cases Dashboard
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "18/10/2021" to text field: "CREATION_DATE_FROM"
    And I select value: "AML - Employee" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I click on tab with label: "List View"
    Then I see value: "AML - Employee" in field: " DOMAIN_CODE" in row: "1" in section name: "List View"
    And I logout from application

  @DNBES-13
  Scenario Outline: [DNBES-13] AML - Employee groups
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "AML - Employee" to filter field: "Domain"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section: "Roles"
    And I logout from application

    Examples:
      | user  | group                              |
      | admin | Prg-NR_Denmark_LC_AML_Employee-DNB |

  @DNBES-13
  Scenario Outline: [DNBES-13] AML - Employee Cases groups
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "AML - Employee" to filter field: "Domain"
    And I see value: "AML - Employee" in field: " DOMAIN_NAME" in row: "1" in section: "Roles"
    And I logout from application

    Examples:
      | user  | group                                |
      | admin | Prg-NR_Denmark_PB_Case_Employee-DNB  |

  @DNBES-13
  Scenario Outline: [DNBES-13] AML - Employee Cases Read Only groups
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

  @DNBES-200
    @DNBES-296
  Scenario Outline: [DNBES-200][DNBES-296] AML investigator role should not be able to create cases on Domains or Org units
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I hove over element with title: "<element>"
    And I click element with label: "<dropdownLabel>"
    Then I see value: "<visibleLabel>" in dropdown field: "DOMAIN_ID"
    And I logout from application

    Examples:
      | element          | dropdownLabel                   | visibleLabel              |
      | Create New Case  | AML - Manual                    | AML - Manual              |
      | Create New Case  | WLM - Sanctions & PEP screening | WLM - Sanctions & PEP     |
      | Create New Alert | AML - Suspicious Activity       | AML - Suspicious Activity |