@all
@cdd_odd
@P1
@cddOdd_Sc201LengthOfRelationshipLogicChange

Feature: [DNBPLATMIG-5823][CRR2024] SC201 Length of relationship logic change

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5823
  Scenario: Validation of values on Shared List Management Page
    When I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    # Sort to have scenario currently in production at the top
    And I click on column header with label: "Status" to sort
    Then I see value: "Currently in production" in field: "cell_sys_sm_field_configuration_status" in row: "1" in section name: "Production"
    When I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
     # + btn
    And I click element by id: "bInfoListsParentNode"
    Then I do not see link with field: "correlationsys_sm_query_shared_lists_tree_viewbranch" and text: "RelationshipLengthList"
    When I click on link with text: "CRR_RelationshipLengthList"
    Then I see value: "CHECK_CODE" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    And I see value: "CHECK_NAME" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    And I see value: "CUSTOMER_TYPE_CODE" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    And I see value: "VALUE_TYPE" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    And I see value: "VALUE" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    And I see value: "SC201" in field: "pairRight fieldspan_sys_sm_field_shared_list_description"
    When I click on link with text: "CRR_CutoffValues"
    Then I do not see value: "SC201" in field: "pairRight fieldspan_sys_sm_field_shared_list_description"
    When I click element by id: "bInfoListsParentNode"
    And I logout from application

  @DNBPLATMIG-5823
  Scenario Outline: Running queries
    When I run DB update: "INSERT INTO DNB_CRR_RELATIONSHIP_LENGTH_RISK (CHECK_CODE,CHECK_NAME,CUSTOMER_TYPE_CODE,VALUE_TYPE,VALUE) values ('<CHECK_CODE>','<CHECK_NAME>','<CUSTOMER_TYPE_CODE>','<VALUE_TYPE>',<VALUE>)"

    Examples:
      | CHECK_CODE | CHECK_NAME             | CUSTOMER_TYPE_CODE | VALUE_TYPE | VALUE        |
      | SC201      | Length of Relationship | P                  | STD        | 428.00000001 |
      | SC201      | Length of Relationship | P                  | MEAN       | 337.00000002 |
      | SC201      | Length of Relationship | C                  | STD        | 243.00000003 |
      | SC201      | Length of Relationship | C                  | MEAN       | 150.00000004 |

  @DNBPLATMIG-5823
  Scenario: Refreshing lists
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-5823
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with part of label: "Channel"
    #When I click on tab with label: "Channel (X)"
    Then I see line of information with text: "Maximum Relationship Length across all Organization Units: <maximumRelationshipLength>." under scenario with name: "SC201 Length of relationship" on CDD Risk Page
    And I see line of information with text: "Scaled risk value: <scaledRiskValue>" under scenario with name: "SC201 Length of relationship" on CDD Risk Page
    When I select value: "RISK_WEIGHT*100" from "DNB_CRR_CONTRIBUTION_WEIGHTS CW JOIN CUSTOMERS C ON CW.CUSTOMER_TYPE_CODE=C.CUSTOMER_TYPE_CODE AND CUSTOMER_PROSPECT=DNB_CUSTOMER_PROSPECT" where "CHECK_CODE='SC201' AND CUSTOMER_ID='PBNO<custID>'"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table

    Examples:
      | custID         | rescoreComment          | scaledRiskValue | maximumRelationshipLength |
      | DNBPLATMIG5823 | DNBPLATMIG-5823 1 Cust1 | -0.45           | 40 months                 |

  @DNBPLATMIG-5823
  Scenario Outline: Running queries
    When I run DB update: "UPDATE CUSTOMERS SET DNB_CUSTOMER_PROSPECT='<DNB_CUSTOMER_PROSPECT>' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | DNB_CUSTOMER_PROSPECT | custID             |
      | P                     | PBNODNBPLATMIG5823 |

  @DNBPLATMIG-5823
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with part of label: "Channel"
    #When I click on tab with label: "Channel (X)"
    And I select value: "RISK_WEIGHT*100" from "DNB_CRR_CONTRIBUTION_WEIGHTS CW JOIN CUSTOMERS C ON CW.CUSTOMER_TYPE_CODE=C.CUSTOMER_TYPE_CODE AND CUSTOMER_PROSPECT=DNB_CUSTOMER_PROSPECT" where "CHECK_CODE='SC201' AND CUSTOMER_ID='PBNO<custID>'"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table

    Examples:
      | custID         | rescoreComment          |
      | DNBPLATMIG5823 | DNBPLATMIG-5823 2 Cust1 |

  @DNBPLATMIG-5823
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with part of label: "Channel"
    #When I click on tab with label: "Channel (X)"
    And I see line of information with text: "Maximum Relationship Length across all Organization Units: <maximumRelationshipLength>." under scenario with name: "SC201 Length of relationship" on CDD Risk Page
    And I see line of information with text: "Scaled risk value: <scaledRiskValue>" under scenario with name: "SC201 Length of relationship" on CDD Risk Page
    When I select value: "RISK_WEIGHT*100" from "DNB_CRR_CONTRIBUTION_WEIGHTS CW JOIN CUSTOMERS C ON CW.CUSTOMER_TYPE_CODE=C.CUSTOMER_TYPE_CODE AND CUSTOMER_PROSPECT=DNB_CUSTOMER_PROSPECT" where "CHECK_CODE='SC201' AND CUSTOMER_ID='<custID>'"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table

    Examples:
      | custID              | rescoreComment          | scaledRiskValue | maximumRelationshipLength |
      | DNNODNBPLATMIG58232 | DNBPLATMIG-5823 1 Cust2 | -0.68           | 47 months                 |

  @DNBPLATMIG-5823
  Scenario Outline: Running queries
    When I run DB update: "UPDATE CUSTOMERS SET DNB_CUSTOMER_PROSPECT='<DNB_CUSTOMER_PROSPECT>' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | DNB_CUSTOMER_PROSPECT | custID              |
      | C                     | DNNODNBPLATMIG58232 |

  @DNBPLATMIG-5823
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<1stCustID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with part of label: "Channel"
    #When I click on tab with label: "Channel (X)"
    And I select value: "RISK_WEIGHT*100" from "DNB_CRR_CONTRIBUTION_WEIGHTS CW JOIN CUSTOMERS C ON CW.CUSTOMER_TYPE_CODE=C.CUSTOMER_TYPE_CODE AND CUSTOMER_PROSPECT=DNB_CUSTOMER_PROSPECT" where "CHECK_CODE='SC201' AND CUSTOMER_ID='<1stCustID>'"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table
    When I run DB update: "UPDATE CUSTOMER_DYNAMIC SET DNB_RESCORE_FLAG='<DNB_RESCORE_FLAG>', NEED_RESCORE_FLAG='<NEED_RESCORE_FLAG>', NEED_RESCORE_TIMESTAMP=(SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL) WHERE CUSTOMER_ID IN ('<1stCustID>', '<2ndCustID>')"
    And I send ssh command: "/opt/netreveal/dnb_qa_batch_1/PF_Scripts/RunCDD.sh"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with label: "Channel (X)"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table

    Examples:
      | 1stCustID           | 2ndCustID          | rescoreComment          | DNB_RESCORE_FLAG | NEED_RESCORE_FLAG |
      | DNNODNBPLATMIG58232 | PBNODNBPLATMIG5823 | DNBPLATMIG-5823 2 Cust2 | Y                | Y                 |

  @DNBPLATMIG-5823
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with part of label: "Channel"
    #When I click on tab with label: "Channel (X)"
    And I select value: "RISK_WEIGHT*100" from "DNB_CRR_CONTRIBUTION_WEIGHTS CW JOIN CUSTOMERS C ON CW.CUSTOMER_TYPE_CODE=C.CUSTOMER_TYPE_CODE AND CUSTOMER_PROSPECT=DNB_CUSTOMER_PROSPECT" where "CHECK_CODE='SC201' AND CUSTOMER_ID='PBNO<custID>'"
    Then I see value: "[RISK_WEIGHT*100]" in field: "cell_DNB_CRR_ContributionScoreWeight" in the table

    Examples:
      | custID         | rescoreComment          |
      | DNBPLATMIG5823 | DNBPLATMIG-5823 3 Cust1 |