@all
@cdd_odd
@P2
@CddOdd_RemoveOldSharedListsReplacedByCrrVersions

Feature: [CRR2023] (S24) Remove old shared lists replaced by "CRR_" versions

  Background:
    Given I open environment

    # TO DO validate in processing model

  @DNBPLATMIG-5829
    # CRR_KYCCountries, CRR_EconomicActivitiesList, CRR_LegalEntities already verified by DNBPLATMIG-5668 and DNBPLATMIG-5593
  Scenario: Visibility of replaced CRR versions
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
    # + btn
    And I click element by id: "bInfoListsParentNode"
    Then I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_BankRelationsList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_DNumberRisk"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_IntededProductRiskList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_IntTxnRiskList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_ManuallyUpgradedRiskList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_MarketsProductBaselineTable"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_PEPClassAssessment"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_PEPClassAssessmentOvr"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_PEPHitListOvr"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_PEPHitScoreList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_PEPHitScoreListOvr"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_ProductRisk"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_RelationshipAssessmentList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_RetailCustomerSegment"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_RHRCountries"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_SanctionHitList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_SARSContactPersonCountList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_SARSContactPersonDispCountList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_SARWeightList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_SelfPEPHitList"
    And I see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "CRR_WLMTFBPAlerts"
     # + btn
    And I click element by id: "bInfoListsParentNode"
    And I logout from application

  @DNBPLATMIG-5829
  Scenario: Invisibility of old shared lists - GUI
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
     # + btn
    And I click element by id: "bInfoListsParentNode"
    Then I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "BankRelationsList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "DNumberRisk"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "EconomicActivitiesList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "IntededProductRiskList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "IntTxnRiskList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "LegalEntities"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "ManuallyUpgradedRiskList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "MarketsProductBaselineTable"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PEPClassAssessment"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PEPClassAssessmentOvr"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PEPHitListOvr"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PEPHitScoreList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PEPHitScoreListOvr"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "PrdRiskLevelMappingTable"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "RelationshipAssessmentList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "RetailCustomerSegment"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "RHRCountries"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "SanctionHitList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "SARSContactPersonCountList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "SARSContactPersonDispCountList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "SARWeightList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "SelfPEPHitList"
    And I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "WLMTFBPAlerts"
     # + btn
    And I click element by id: "bInfoListsParentNode"
    And I logout from application

  @DNBPLATMIG-5829
  Scenario Outline: Invisibility of old shared lists - DB
    When I select all values from "SHARED_LIST_COLUMN" where "SHARED_LIST_ID IN (SELECT SHARED_LIST_ID FROM SHARED_LIST WHERE NAME IN (<names>))" and expect empty table
    And I select all values from "SHARED_LIST" where "NAME IN (<names>)" and expect empty table

    Examples:
      | names                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | 'BankRelationsList','DNumberRisk','EconomicActivitiesList','IntededProductRiskList','IntTxnRiskList','LegalEntities','ManuallyUpgradedRiskList','MarketsProductBaselineTable','PEPClassAssessment','PEPClassAssessmentOvr','PEPHitListOvr','PEPHitScoreList','PEPHitScoreListOvr','PrdRiskLevelMappingTable','RelationshipAssessmentList','RetailCustomerSegment','RHRCountries','SanctionHitList','SARSContactPersonCountList','SARSContactPersonDispCountList','SARWeightList','SelfPEPHitList','WLMTFBPAlerts' |

  @DNBPLATMIG-5829
  Scenario Outline: Invisibility of old shared lists tables - DB
    When I select value: "TABLE_NAME" from "ALL_TABLES" where "OWNER LIKE '%DNB_UPGRADE_LOT3%' AND TABLE_NAME IN (<names>)" and expect empty table

    Examples:
      | names                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | 'DNB_BANK_RELATIONS_LIST', 'DNB_D_NUMBER_RISK', 'DNB_INTENDED_PRODUCT_LIST', 'DNB_INT_TXN_RISK_LIST','DNB_MAN_UPGRADED_RISK_LIST', 'DNB_MARKETS_PRODUCT_BASELINE_TABLE', 'DNB_PEP_CLASS_ASSESSMENT','DNB_PEP_HIT_LIST_OVR', 'DNB_PEP_HIT_SCORE_LIST', 'DNB_PEP_HIT_SCORE_LIST_OVR', 'DNB_WLM_RELATION_ASSESSMENT','DNB_RETAIL_CUSTOMER_SEGMENT', 'DNB_SANCTION_HIT_LIST', 'DNB_SARS_CONTACT_PERSON', 'DNB_SARS_CONTACT_PERSON_DISP','DNB_SAR_WEIGHT_LIST', 'DNB_SELF_PEP_HIT', 'DNB_WLM_TFBP_ALERTS' |