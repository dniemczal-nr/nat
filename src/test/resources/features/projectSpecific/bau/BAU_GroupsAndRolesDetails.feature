@all
@bau
@P2
@Groups_RolesBAU
Feature: [BAU][P2] BAU - Groups and Roles Details

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen

  @DNBES-232
    @DNBES-252
  Scenario Outline: [DNBES-232][DNBES-252] Groups ReadOnly_Case_Employee-DNB should be created for Norway Org Units
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "DNB Back Office Read only" to filter field: "Role"
    And I enter value: "AML - External Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Back Office Read only | ROLE_NAME   | 1          | Roles        |
      | AML - External Employee   | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB Read Only AML Cases" to filter field: "Role"
    And I enter value: "AML - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Read Only AML Cases | ROLE_NAME   | 1          | Roles        |
      | AML - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB CDD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB ODD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | ODD - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB WLM Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | WLM - Employee          | DOMAIN_NAME | 1          | Roles        |
    And I logout from application

    Examples:
      | group                                            |
      | Prg-NR_Norway_Eiendom_ReadOnly_Case_Employee-DNB |
      | Prg-NR_Norway_PM_ReadOnly_Case_Employee-DNB      |
      | Prg-NR_Norway_LC_ReadOnly_Case_Employee-DNB      |
      | Prg-NR_Norway_Markets_ReadOnly_Case_Employee-DNB |
      | Prg-NR_Norway_PB_ReadOnly_Case_Employee-DNB      |

  @DNBES-219
    @DNBES-252
  Scenario Outline: [DNBES-219][DNBES-252] Groups ReadOnly_Case_Employee-DNB should be created for Norway Org Units
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "DNB Add/Remove Case Document" to filter field: "Role"
    And I enter value: "AML - External Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | AML - External Employee      | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "CDD - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee               | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "ODD - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | ODD - Employee               | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "WLM - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | WLM - Employee               | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB CDD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB ODD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | ODD - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB WLM Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | WLM - Employee          | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "DNB Read Only AML Cases" to filter field: "Role"
    And I enter value: "AML - External Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Read Only AML Cases | ROLE_NAME   | 1          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 1          | Roles        |
    And I logout from application

    Examples:
      | group                                                       |
      | Prg-NR_Norway_AssetManagement_ReadOnly_CaseDoc_Employee-DNB |
      | Prg-NR_Norway_SME_ReadOnly_CaseDoc_Employee-DNB             |
      | Prg-NR_Norway_Livsforsikring_ReadOnly_CaseDoc_Employee-DNB  |
      | Prg-NR_Norway_Naeringseiendom_ReadOnly_CaseDoc_Employee-DNB |
      | Prg-NR_Norway_Other_ReadOnly_CaseDoc_Employee-DNB           |

  @DNBES-252
  Scenario Outline: [DNBES-252] For External Alerts, we would like a new domain on the same level (i.e. not a sub-domain) for example AML-EXTERNAL-EMPLOYEE.
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "DNB AML Alerts" to filter field: "Role"
    And I enter value: "AML - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB AML Alerts | ROLE_NAME   | 1          | Roles        |
      | AML - Employee | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB Back Office" to filter field: "Role"
    And I enter value: "AML - External Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Back Office         | ROLE_NAME   | 1          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 1          | Roles        |
    And I logout from application

    Examples:
      | group                              |
      | Prg-NR_Denmark_LC_AML_Employee-DNB |

  @DNBES-252
  Scenario Outline: [DNBES-252] For External Alerts, we would like a new domain on the same level (i.e. not a sub-domain) for example AML-EXTERNAL-EMPLOYEE.
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "DNB AML Cases" to filter field: "Role"
    And I enter value: "AML - External Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB AML Cases           | ROLE_NAME   | 1          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB Back Office" to filter field: "Role"
    And I enter value: "AML - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE           | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Back Office | ROLE_NAME   | 1          | Roles        |
      | AML - Employee  | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB CDD Cases" to filter field: "Role"
    And I enter value: "CDD - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Cases  | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB ODD Cases" to filter field: "Role"
    And I enter value: "ODD - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Cases  | ROLE_NAME   | 1          | Roles        |
      | ODD - Employee | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB WLM Cases" to filter field: "Role"
    And I enter value: "WLM - Employee" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Cases  | ROLE_NAME   | 1          | Roles        |
      | WLM - Employee | DOMAIN_NAME | 1          | Roles        |
    And I logout from application

    Examples:
      | group                                |
      | Prg-NR_Denmark_SME_Case_Employee-DNB |

  @DNBES-243
  Scenario Outline: [DNBES-243] Groups ReadOnly_Case_Employee-DNB should be created for Norway Org Units
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "DNB Back Office Read only" to filter field: "Role"
    And I enter value: "AML - Suspicious Activity" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Back Office Read only | ROLE_NAME   | 1          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB Add/Remove Case Document" to filter field: "Role"
    And I enter value: "AML - Manual" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | AML - Manual                 | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "CDD" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | CDD                          | DOMAIN_NAME | 1          | Roles        |
    When I enter value: "CDD - ODD" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Add/Remove Case Document | ROLE_NAME   | 1          | Roles        |
      | CDD - ODD                    | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB CDD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | CDD                     | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB ODD Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Cases Read Only | ROLE_NAME   | 1          | Roles        |
      | CDD - ODD               | DOMAIN_NAME | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB WLM Cases Read Only" to filter field: "Role"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME | ROW NUMBER | SECTION NAME |
      | DNB WLM Cases Read Only | ROLE_NAME  | 1          | Roles        |
    When I clear filters on interactive section
    And I enter value: "DNB Read Only AML Cases" to filter field: "Role"
    And I enter value: "AML - External" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Read Only AML Cases | ROLE_NAME   | 1          | Roles        |
      | AML - External          | DOMAIN_NAME | 1          | Roles        |
    And I logout from application

    Examples:
      | group                                  |
      | Prg-NR_Denmark_PB_ReadOnly_CaseDoc-DNB |

  @DNBPLATMIG-3251
    @DNBPLATMIG-3300
  Scenario Outline: [AC S2][AC S3][DNBPLATMIG-3251][DNBPLATMIG-3300] Addition of *Agrmt_Banks* Groups - <newName>
    When I enter value: "<newName>" to filter field: "Group Name"
    Then I see "1" rows in table with ID: "DNB_base_GroupList_interactiveListTable"
    When I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I enter value: "<role>" to filter field: "Role"
    And I enter value: "WLM - Filtering Transactions" to filter field: "Domain"
    Then I see following values in table in section with following name
      | VALUE                        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | <role>                       | ROLE_NAME   | 1          | Roles        |
      | WLM - Filtering Transactions | DOMAIN_NAME | 1          | Roles        |
      | WLM Agreementbanks           | ORG_NAME    | 1          | Roles        |

    Examples:
      | newName                                       | role                            |
      | Prg-NR_Agrmt_Banks_WLMRT_Approver_Payment-DNB | DNB WLM Approver                |
      | Prg-NR_Agrmt_Banks_WLMRT_Payment-DNB          | DNB Back Office                 |
      | Prg-NR_Agrmt_Banks_WLMRT_Payment-DNB          | DNB WLM Investigator Real Time  |
      | Prg-NR_Agrmt_Banks_Report_Builder_Payment-DNB | DNB Login                       |
      | Prg-NR_Agrmt_Banks_Report_Builder_Payment-DNB | DNB Basic Permissions           |
      | Prg-NR_Agrmt_Banks_Report_Builder_Payment-DNB | DNB Command And Control Builder |
      | Prg-NR_Agrmt_Banks_WLMRT_Single_Lookup-DNB    | DNB Single Look Up              |
      | Prg-NR_Agrmt_Banks_WLMRT_Single_Lookup-DNB    | SNA_search_search               |