@all
@casesMigration
@P2
@Common_RemovalGroupsFromBC
Feature: [DNBPLATMIG-5729] Removal of 126 groups in BC config file delivered in S21

  Background:


  @DNBPLATMIG-5729
  Scenario Outline: Check data base tables
    When I select all values from "GRP_ORG_DOM_ROLE_RELATIONS" where "GROUP_ID IN (SELECT ID FROM GROUPS WHERE NAME in (<groups>))" and expect empty table
    And I select all values from "USER_GROUP_RELATIONS" where "GROUP_ID IN (SELECT ID FROM GROUPS WHERE NAME in (<groups>))" and expect empty table
    And I select all values from "GRP_ORG_DOM_ROLE_REVOCATIONS" where "GROUP_ID IN (SELECT ID FROM GROUPS WHERE NAME in (<groups>))" and expect empty table
    And I select all values from "GROUPS" where "GROUP_ID IN (SELECT ID FROM GROUPS WHERE NAME in (<groups>))" and expect empty table

    Examples:
      | groups                                                                  |
      | 'Prg-NR_Sweden_Markets_ReadOnly_Case-DNB'                               |
      | 'Prg-NR_Sweden_Markets_ReadOnly_CDD-DNB'                                |
      | 'Prg-NR_Sweden_Markets_ReadOnly_ODD-DNB'                                |
      | 'Prg-NR_Sweden_Markets_ReadOnly_WLMBatch-DNB'                           |
      | 'Prg-NR_Sweden_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB'    |
      | 'Prg-NR_Sweden_Markets_WLMBatch_Dashboard-DNB'                          |
      | 'Prg-NR_Sweden_Markets_WLMBatch_Employee-DNB'                           |
      | 'Prg-NR_Sweden_Markets_WLMBatch-DNB'                                    |
      | 'Prg-NR_USA_Markets_AML_Dashboard_SLA_Administration-DNB'               |
      | 'Prg-NR_USA_Markets_AML_Dashboard-DNB'                                  |
      | 'Prg-NR_USA_Markets_AML_Employee-DNB'                                   |
      | 'Prg-NR_USA_Markets_AML-DNB'                                            |
      | 'Prg-NR_USA_Markets_Case_Dashboard-DNB'                                 |
      | 'Prg-NR_USA_Markets_Case_Employee-DNB'                                  |
      | 'Prg-NR_Singapore_Markets_AML_Dashboard_SLA_Administration-DNB'         |
      | 'Prg-NR_Singapore_Markets_AML_Dashboard-DNB'                            |
      | 'Prg-NR_Singapore_Markets_AML_Employee-DNB'                             |
      | 'Prg-NR_Singapore_Markets_AML-DNB'                                      |
      | 'Prg-NR_Singapore_Markets_Case_Dashboard-DNB'                           |
      | 'Prg-NR_Singapore_Markets_Case_Employee-DNB'                            |
      | 'Prg-NR_Singapore_Markets_Case-DNB'                                     |
      | 'Prg-NR_Singapore_Markets_CDD_Dashboard-DNB'                            |
      | 'Prg-NR_Singapore_Markets_WLMBatch_Employee-DNB'                        |
      | 'Prg-NR_Singapore_Markets_WLMBatch-DNB'                                 |
      | 'WLMRT_Dashboard_TF_Admin'                                              |
      | 'Prg-NR_Singapore_Markets_CDD_Employee-DNB'                             |
      | 'Prg-NR_Singapore_Markets_CDD-DNB'                                      |
      | 'Prg-NR_Singapore_Markets_CommandControlBuilder_AML-DNB'                |
      | 'Prg-NR_Singapore_Markets_ODD_Dashboard-DNB'                            |
      | 'Prg-NR_Singapore_Markets_ODD_Employee-DNB'                             |
      | 'Prg-NR_Singapore_Markets_ODD-DNB'                                      |
      | 'Prg-NR_Singapore_Markets_ReadOnly_AML-DNB'                             |
      | 'Prg-NR_Singapore_Markets_ReadOnly_Case_Employee-DNB'                   |
      | 'Prg-NR_Singapore_Markets_ReadOnly_CaseComment-DNB'                     |
      | 'Prg-NR_Singapore_Markets_ReadOnly_Case-DNB'                            |
      | 'Prg-NR_Singapore_Markets_ReadOnly_CDD-DNB'                             |
      | 'Prg-NR_Singapore_Markets_ReadOnly_ODD-DNB'                             |
      | 'Prg-NR_Singapore_Markets_ReadOnly_WLMBatch-DNB'                        |
      | 'Prg-NR_Singapore_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB' |
      | 'Prg-NR_Singapore_Markets_WLMBatch_Dashboard-DNB'                       |
      | 'Prg-NR_USA_Markets_Case-DNB'                                           |
      | 'Prg-NR_USA_Markets_CDD_Dashboard-DNB'                                  |
      | 'Prg-NR_USA_Markets_CDD_Employee-DNB'                                   |
      | 'Prg-NR_USA_Markets_CDD-DNB'                                            |
      | 'Prg-NR_USA_Markets_CommandControlBuilder_AML-DNB'                      |
      | 'Prg-NR_USA_Markets_ODD_Dashboard-DNB'                                  |
      | 'Prg-NR_USA_Markets_ODD_Employee-DNB'                                   |
      | 'Prg-NR_USA_Markets_ODD-DNB'                                            |
      | 'Prg-NR_USA_Markets_ReadOnly_AML-DNB'                                   |
      | 'Prg-NR_USA_Markets_ReadOnly_Case_Employee-DNB'                         |
      | 'Prg-NR_USA_Markets_ReadOnly_CaseComment-DNB'                           |
      | 'Prg-NR_USA_Markets_ReadOnly_Case-DNB'                                  |
      | 'Prg-NR_USA_Markets_ReadOnly_CDD-DNB'                                   |
      | 'Prg-NR_USA_Markets_ReadOnly_ODD-DNB'                                   |
      | 'Prg-NR_USA_Markets_ReadOnly_WLMBatch-DNB'                              |
      | 'Prg-NR_USA_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB'       |
      | 'Prg-NR_USA_Markets_WLMBatch_Dashboard-DNB'                             |
      | 'Prg-NR_USA_Markets_WLMBatch_Employee-DNB'                              |
      | 'Prg-NR_USA_Markets_WLMBatch-DNB'                                       |
      | 'Prg-NR_USA_MINC_AML_Dashboard_SLA_Administration-DNB'                  |
      | 'Prg-NR_USA_MINC_AML_Dashboard-DNB'                                     |
      | 'Prg-NR_USA_MINC_AML_Employee-DNB'                                      |
      | 'Prg-NR_USA_MINC_AML-DNB'                                               |
      | 'Prg-NR_USA_MINC_Case_Dashboard-DNB'                                    |
      | 'Prg-NR_USA_MINC_Case_Employee-DNB'                                     |
      | 'Prg-NR_USA_MINC_Case-DNB'                                              |
      | 'Prg-NR_USA_MINC_CDD_Dashboard-DNB'                                     |
      | 'Prg-NR_USA_MINC_CDD_Employee-DNB'                                      |
      | 'Prg-NR_USA_MINC_CDD-DNB'                                               |
      | 'Prg-NR_USA_MINC_CommandControlBuilder_AML-DNB'                         |
      | 'Prg-NR_USA_MINC_ODD_Dashboard-DNB'                                     |
      | 'Prg-NR_USA_MINC_ODD_Employee-DNB'                                      |
      | 'Prg-NR_USA_MINC_ODD-DNB'                                               |
      | 'Prg-NR_USA_MINC_ReadOnly_AML-DNB'                                      |
      | 'Prg-NR_USA_MINC_ReadOnly_Case_Employee-DNB'                            |
      | 'Prg-NR_USA_MINC_ReadOnly_CaseComment-DNB'                              |
      | 'Prg-NR_USA_MINC_ReadOnly_Case-DNB'                                     |
      | 'Prg-NR_USA_MINC_ReadOnly_CDD-DNB'                                      |
      | 'Prg-NR_USA_MINC_ReadOnly_ODD-DNB'                                      |
      | 'Prg-NR_USA_MINC_ReadOnly_WLMBatch-DNB'                                 |
      | 'Prg-NR_USA_MINC_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB'          |
      | 'Prg-NR_USA_MINC_WLMBatch_Dashboard-DNB'                                |
      | 'Prg-NR_USA_MINC_WLMBatch_Employee-DNB'                                 |
      | 'Prg-NR_USA_MINC_WLMBatch-DNB'                                          |
      | 'Prg-NR_UK_Markets_AML_Dashboard_SLA_Administration-DNB'                |
      | 'Prg-NR_UK_Markets_AML_Dashboard-DNB'                                   |
      | 'Prg-NR_UK_Markets_AML_Employee-DNB'                                    |
      | 'Prg-NR_UK_Markets_AML-DNB'                                             |
      | 'Prg-NR_UK_Markets_Case_Dashboard-DNB'                                  |
      | 'Prg-NR_UK_Markets_Case_Employee-DNB'                                   |
      | 'Prg-NR_UK_Markets_Case-DNB'                                            |
      | 'Prg-NR_UK_Markets_CDD_Dashboard-DNB'                                   |
      | 'Prg-NR_UK_Markets_CDD_Employee-DNB'                                    |
      | 'Prg-NR_UK_Markets_CDD-DNB'                                             |
      | 'Prg-NR_UK_Markets_CommandControlBuilder_AML-DNB'                       |
      | 'Prg-NR_UK_Markets_ODD_Dashboard-DNB'                                   |
      | 'Prg-NR_UK_Markets_ODD_Employee-DNB'                                    |
      | 'Prg-NR_UK_Markets_ODD-DNB'                                             |
      | 'Prg-NR_UK_Markets_ReadOnly_AML-DNB'                                    |
      | 'Prg-NR_UK_Markets_ReadOnly_Case_Employee-DNB'                          |
      | 'Prg-NR_UK_Markets_ReadOnly_CaseComment-DNB'                            |
      | 'Prg-NR_UK_Markets_ReadOnly_Case-DNB'                                   |
      | 'Prg-NR_UK_Markets_ReadOnly_CDD-DNB'                                    |
      | 'Prg-NR_UK_Markets_ReadOnly_ODD-DNB'                                    |
      | 'Prg-NR_UK_Markets_ReadOnly_WLMBatch-DNB'                               |
      | 'Prg-NR_UK_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB'        |
      | 'Prg-NR_UK_Markets_WLMBatch_Dashboard-DNB'                              |
      | 'Prg-NR_UK_Markets_WLMBatch_Employee-DNB'                               |
      | 'Prg-NR_UK_Markets_WLMBatch-DNB'                                        |
      | 'Prg-NR_Sweden_Markets_AML_Dashboard_SLA_Administration-DNB'            |
      | 'Prg-NR_Sweden_Markets_AML_Dashboard-DNB'                               |
      | 'Prg-NR_Sweden_Markets_AML_Employee-DNB'                                |
      | 'Prg-NR_Sweden_Markets_AML-DNB'                                         |
      | 'Prg-NR_Sweden_Markets_Case_Dashboard-DNB'                              |
      | 'Prg-NR_Sweden_Markets_Case_Employee-DNB'                               |
      | 'Prg-NR_Sweden_Markets_Case-DNB'                                        |
      | 'Prg-NR_Sweden_Markets_CDD_Dashboard-DNB'                               |
      | 'Prg-NR_Sweden_Markets_CDD_Employee-DNB'                                |
      | 'Prg-NR_Sweden_Markets_CDD-DNB'                                         |
      | 'Prg-NR_Sweden_Markets_CommandControlBuilder_AML-DNB'                   |
      | 'Prg-NR_Sweden_Markets_ODD_Dashboard-DNB'                               |
      | 'Prg-NR_Sweden_Markets_ODD_Employee-DNB'                                |
      | 'Prg-NR_Sweden_Markets_ODD-DNB'                                         |
      | 'Prg-NR_Sweden_Markets_ReadOnly_AML-DNB'                                |
      | 'Prg-NR_Sweden_Markets_ReadOnly_Case_Employee-DNB'                      |
      | 'Prg-NR_Sweden_Markets_ReadOnly_CaseComment-DNB'                        |

  @DNBPLATMIG-5729
  Scenario Outline: Check groups visibility in the application
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group>" to filter field: "Group Name"
    Then I see no rows in section name: "Groups"
    Examples:
      | group                     |
      | Prg-NR_Sweden_Markets_    |
      | Prg-NR_USA_Markets_       |
      | Prg-NR_Singapore_Markets_ |
      | WLMRT_Dashboard_TF_Admin  |
      | Prg-NR_USA_MINC_          |
      | Prg-NR_UK_Markets_        |

  @DNBPLATMIG-5729
  Scenario Outline: Check groups visibility in user details
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with part of label: "Groups"
    And I do not see value: "<group>" in dropdown field: "LIST_FROM"
    Examples:
      | group                     |
      | Prg-NR_Sweden_Markets_    |
      | Prg-NR_USA_Markets_       |
      | Prg-NR_Singapore_Markets_ |
      | WLMRT_Dashboard_TF_Admin  |
      | Prg-NR_USA_MINC_          |
      | Prg-NR_UK_Markets_        |