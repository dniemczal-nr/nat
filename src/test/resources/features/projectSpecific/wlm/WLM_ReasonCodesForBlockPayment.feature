@all
@wlm
@P2
@WLM_ReasonCodesForBlockPayment
Feature: [WLM][P2][DNBPLATMIG-4548][DNBPLATMIG-4786] WLM - Reason codes for Block Payment workflow

  # Ticket DNBPLATMIG-4786 is a defect repairing, which was found in DNBPLATMIG-4548

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4786_Prerequirements
  Scenario Outline: Sending message with a customer
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                     |
      | DNBPLATMIG-4786_Customer.xml |

  @DNBPLATMIG-4786_1
  Scenario Outline: Verify if customer is created
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see value: "<custID>" in field: "CUSTOMER_SOURCE_REF_ID" in the table
    And I logout from application

    Examples:
      | custID               |
      | 02096044844_TEST_999 |

  @DNBPLATMIG-4786_2
  Scenario Outline: DB update
    When I run DB update: "INSERT INTO <query>"

    Examples:
      | query                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | ACCOUNTS (ACCOUNT_ID, ACCOUNT_SOURCE_UNIQUE_ID, ACCOUNT_SOURCE_REF_ID, ACCOUNT_NAME, PRIMARY_CUSTOMER_ID, ACCOUNT_STATUS_CODE, CURRENCY_CODE, LAST_UPDATED_TIMESTAMP, BRANCH_ID, RELATIONSHIP_MGR_ID, PRODUCT_SOURCE_TYPE_CODE, ORG_UNIT_CODE, ORG_UNIT_ID, DATE_OPENED, ACCOUNT_BALANCE, CREDIT_DEBIT_CODE, PRIMARY_CARD_ID, FULL_ADDRESS, CITY, COUNTRY_CODE, HOLDING_BANK_NAME, CURRENCY_CODE_BASE, ACCOUNT_BALANCE_BASE) VALUES ('PBNO187753', 'PBNO187753', '90018775399', 'Thomas Bankfunksjonaer''s PMNO account', 'PMNODN2102115100_PI_357', 'OP', 'EUR', TO_TIMESTAMP('2022-11-29 19:55:26.980059000', 'YYYY-MM-DD HH24:MI:SS.FF'), '11', '3', '0001', 'PMNO', '1061', TO_DATE('2020-02-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '22763.38', 'C', 'CARD-564-20090105', 'City, ES', 'City', 'ES', 'Washington Mutual', 'EUR', '91053.52') |
      | CUSTOMER_ACCOUNT_LINK (ACCOUNT_ID, CUSTOMER_ID, LAST_UPDATED_TIMESTAMP, CUSTOMER_ROLE, FROM_DATE, TO_DATE)VALUES ('PBNO187753', 'PMNODN2102115100_PI_357', TO_TIMESTAMP('2022-11-08 21:16:18.069532000', 'YYYY-MM-DD HH24:MI:SS.FF'), 'MAIN', TO_DATE('2009-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_DATE('9999-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'))                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |

  @DNBPLATMIG-4548_1
    @DNBPLATMIG-4786_3
  Scenario Outline: [AC S12] Request
    When I send "1" number of messages with name: "<fileName>"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    Then I see value: "<custID>" in field: "CustNo" in the table
    And I see value: "<accountNo>" in field: "AccountNo" in the table
    When I run Request Block action
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    Then I see value: "Positive/true sanction or embargo hit" in dropdown field: "workflowReasonCode"
    But I do not see value: "Real hit" in dropdown field: "workflowReasonCode"
    When I run Block action with reason "Positive/true sanction or embargo hit - transaction frozen"
    Then I see page with title: "Home Page"
    And I logout from application

    Examples:
      | messageID  | custID               | accountNo   | fileName                           |
      | Real test4 | 02096044844_TEST_999 | 90018775399 | DNBPLATMIG-4786_AddTransaction.xml |

  @DNBPLATMIG-4786_4
  Scenario: Materialized view
    When I run DB update from file: "DNBPLATMIG-4786_Drop materialized view.sql"
    When I run DB update from file: "DNBPLATMIG-4786_Create materialized view.sql"
    When I run DB update from file: "DNBPLATMIG-4786_Comment on materialized view.sql"
    And I refresh materialized view with name: "V_DNB_LIST_CONTENT_BLOCKED"


  @DNBPLATMIG-4548_2
    @DNBPLATMIG-4786_5
  Scenario Outline: [AC S12] Customer rescoring
    When I go to Customer with id: "<custID>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click on tab with label: "Alerts"
    Then I see value: "WDR" in field: "ALERT_IDENTIFIER" in the table
    When I run rescore on current customer
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I click on tab with part of label: "Override"
    And I wait here for several seconds
    Then I see following values in field
      | VALUE                                        | FIELD NAME                                                          |
      | SC015 Confirmed transactions Sanction Stop   | pairRight fieldspan_DNB_CDD_OverridesActived  platformRedBackground |
      | Blocked WLM realtime transaction [Y/N]: Yes. | cell_CDD_ContributionInfo_1                                         |

    Examples:
      | custName        | custID               |
      | OSAMA BIN LADEN | 02096044844_TEST_999 |