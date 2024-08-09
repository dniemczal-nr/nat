@cdd_odd
@P1
@cddOdd_Sc403_customer_type_differentiation
Feature: [DNBPLATMIG-6166][CRR 2024] SC403 customer type differentiation

  Background:
    Given I open environment

  @DNBPLATMIG-6166
  Scenario: Clear DNB_CRR_INTENDED_PRODUCT_LIST table
    When I run DB update: "DELETE FROM DNB_CRR_INTENDED_PRODUCT_LIST"

  @DNBPLATMIG-6166
  Scenario Outline: Table DNB_CRR_INTENDED_PRODUCT_LIST update
    When I run DB update: "INSERT INTO DNB_CRR_INTENDED_PRODUCT_LIST (CODE,DESCRIPTION,CUSTOMER_TYPE,ORGUNIT_CODE,RISK_LEVEL,RISK_SCORE) VALUES (<CODE>,<DESCRIPTION>,<CUSTOMER_TYPE>,<ORGUNIT_CODE>,<RISK_LEVEL>,<RISK_SCORE>)"

    Examples:
      | CODE  | DESCRIPTION                 | CUSTOMER_TYPE | ORGUNIT_CODE | RISK_LEVEL  | RISK_SCORE |
      | 'LE'  | 'Lending'                   | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'PBI' | 'Private Banking/Investors' | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'CA'  | 'Current Account'           | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'CBP' | 'Cross Border Payments'     | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'CC'  | 'Credit Card'               | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'LC'  | 'Letter of Credit'          | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'KRY' | 'Crypto Currencies'         | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'BET' | 'Money Transfer Business'   | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'O'   | 'Other'                     | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'VZ'  | 'Unknown'                   | 'C'           | 'SHA'        | 'HIGH'      | 100        |
      | 'LE'  | 'Lending'                   | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'PBI' | 'Private Banking/Investors' | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'CA'  | 'Current Account'           | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'CBP' | 'Cross Border Payments'     | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'CC'  | 'Credit Card'               | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'LC'  | 'Letter of Credit'          | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'KRY' | 'Crypto Currencies'         | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'BET' | 'Money Transfer Business'   | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'O'   | 'Other'                     | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'VZ'  | 'Unknown'                   | 'P'           | 'SHA'        | 'HIGH'      | 99         |

  @DNBPLATMIG-6166
  Scenario: Shared Lists refresh
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I logout from application

  @DNBPLATMIG-6166
  Scenario Outline: Sending RT messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "<number>" number of messages with name: "<message>"

    Examples:
      | login | password | number | message                           |
      | admin | password | 1      | DNBPLATMIG-6199_CorporateCust.xml |
      | admin | password | 1      | DNBPLATMIG-6199_PersonalCust.xml  |

  @DNBPLATMIG-6166
  Scenario Outline: Table DNB_CLASSIFICATION_INSTANCE update
    When I run DB update: "insert into DNB_CLASSIFICATION_INSTANCE (customer_id, orgunit_code, classification_attribute, classification_value, deleted_flag) values (<customer_id>, <orgunit_code>, <classification_attribute>, <classification_value>, <deleted_flag>)"

    Examples:
      | customer_id       | orgunit_code | classification_attribute | classification_value | deleted_flag |
      | 'PBNO111111111LF' | 'PBNO'       | 'BANKRELATION'           | 'CA'                 | 'N'          |
      | 'PBNO111111111LF' | 'PBNO'       | 'BANKRELATION'           | 'KRY'                | 'N'          |
      | 'PBNO111111111LF' | 'PBNO'       | 'BANKRELATION'           | 'BET'                | 'N'          |
      | 'PBNO111111111LF' | 'PBNO'       | 'BANKRELATION'           | 'XX'                 | 'N'          |
      | 'PBNO222222222LF' | 'PBNO'       | 'CUSTOMERRELATION'       | 'CA'                 | 'N'          |
      | 'PBNO222222222LF' | 'PBNO'       | 'CUSTOMERRELATION'       | 'KRY'                | 'N'          |
      | 'PBNO222222222LF' | 'PBNO'       | 'CUSTOMERRELATION'       | 'CCC'                | 'N'          |

  @DNBPLATMIG-6166
  Scenario Outline: GUI verification
    When I log into application by login: "<login>" and password: "<password>"
    And I go to Customer with id: "<customer>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with part of label: "Product"
    Then I see value: "SC403" in field: "cell_CDD_ContributionCheckName_1" in the table
    When I run rescore on current customer with specified comment: "DNBPLATMIG-6199 Test"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6199 Test"
    And I click on tab with part of label: "Product"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "Code: <code1>. Description: <description1>. Risk level: <risk_level1>. Risk score: <risk_score1>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"
    And I see value: "Code: <code2>. Description: <description2>. Risk level: <risk_level2>. Risk score: <risk_score2>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"
    And I see value: "Product code representing the highest detected risk level is: <code3>. The MAX of the contributions <max_score> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"

    Examples:
      | login | password | customer    | scenario                    | code1 | description1            | risk_level1 | risk_score1 | code2 | description2      | risk_level2 | risk_score2 | code3 | max_score | rowNo |
      | admin | password | 111111111LF | SC403 Intended Product Risk | BET   | Money Transfer Business | HIGH        | 85          | CA    | Current Account   | INCREASED   | 60          | VZ    | 100.0     | 1     |
      | admin | password | 222222222LF | SC403 Intended Product Risk | CA    | Current Account         | INCREASED   | 55          | KRY   | Crypto Currencies | HIGH        | 80          | VZ    | 99.0      | 1     |