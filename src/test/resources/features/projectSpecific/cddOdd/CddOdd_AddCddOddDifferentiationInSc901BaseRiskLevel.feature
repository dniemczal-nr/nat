@all
@cdd_odd
@P1
@CddOdd_AddCddOddDifferentation

Feature: [CRR2024] Add CDD/ODD Differentiation in SC901 Base Risk Level

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5995
  Scenario: Validation of column CUSTOMER_PROSPECT on Shared List Page
    When I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
    # + btn
    And I click element by id: "bInfoListsParentNode"
    And I click element by text: "CRR_BaseScore"
    Then I see value: "CUSTOMER_PROSPECT" in field: "cell_sys_sm_field_shared_list_column_name" in the table
    # + btn
    When I click element by id: "bInfoListsParentNode"
    And I logout from application

  @DNBPLATMIG-5995
    # DNBPLATMIG5995CP is added by message in prerequirements and it's needed to change for him proper CUSTOMER_TYPE_CODE and DNB_CUSTOMER_PROSPECT
  Scenario Outline: DB Update for <custID>
    When I run DB update: "UPDATE CUSTOMERS SET CUSTOMER_TYPE_CODE='<CUSTOMER_TYPE_CODE>', DNB_CUSTOMER_PROSPECT='<DNB_CUSTOMER_PROSPECT>' WHERE CUSTOMER_SOURCE_REF_ID='<custID>'"
    Examples:
      | custID           | CUSTOMER_TYPE_CODE | DNB_CUSTOMER_PROSPECT |
      | DNBPLATMIG5995CP | C                  | P                     |

  @DNBPLATMIG-5995
  Scenario Outline: Rescoring and validation of Other pillar with given customer
    # In case of CUSTOMER_TYPE P AND CUSTOMER_PROSPECT P first customer doesn't have scenarios, so
    # manually is taken second record from db
    When I select value: "BASE_SCORE" from "DNB_CRR_BASE_RISK_TABLE" where "CUSTOMER_TYPE = '<CUSTOMER_TYPE>' AND CUSTOMER_PROSPECT = '<CUSTOMER_PROSPECT>' AND ORGUNIT_CODE = 'SHA'"
    And I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with label: "Other (X)"
    Then I see value: "[BASE_SCORE]" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I logout from application

    Examples:
      | custID              | rescoreComment     | CUSTOMER_TYPE | CUSTOMER_PROSPECT |
      | 02096044844_TEST_26 | DNBPLATMIG-5995-PP | P             | P                 |
      | DNBPLATMIG5995CP    | DNBPLATMIG-5995-CP | C             | P                 |

  @DNBPLATMIG-5995
  Scenario Outline: Rescoring and validation of Other pillar
    When I select value: "CUSTOMER_SOURCE_REF_ID" from "CUSTOMERS" where "CUSTOMER_TYPE_CODE = '<CUSTOMER_TYPE>' AND DNB_CUSTOMER_PROSPECT = '<CUSTOMER_PROSPECT>' AND ORGUNIT_CODE NOT IN ('DNNO', 'EINO') AND ROWNUM=1"
    And I select value: "BASE_SCORE" from "DNB_CRR_BASE_RISK_TABLE" where "CUSTOMER_TYPE = '<CUSTOMER_TYPE>' AND CUSTOMER_PROSPECT = '<CUSTOMER_PROSPECT>' AND ORGUNIT_CODE = 'SHA'"
    And I go to Customer with id: "[CUSTOMER_SOURCE_REF_ID]"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    When I click on tab with label: "Other (X)"
    Then I see value: "[BASE_SCORE]" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I logout from application

    Examples:
      | rescoreComment     | CUSTOMER_TYPE | CUSTOMER_PROSPECT |
      | DNBPLATMIG-5995-CC | C             | C                 |
      | DNBPLATMIG-5995-PC | P             | C                 |
