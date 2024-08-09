@cdd_odd
@P2
@cddOdd_Sc403_missing_value_handling
Feature: [DNBPLATMIG-6294][CRR 2024] SC403 missing value handling

  Background:
    Given I open environment

  @DNBPLATMIG-6294
  Scenario: Clear DNB_CRR_INTENDED_PRODUCT_LIST table
    When I run DB update: "DELETE FROM DNB_CRR_INTENDED_PRODUCT_LIST"

  @DNBPLATMIG-6294
  Scenario Outline: Table DNB_CRR_INTENDED_PRODUCT_LIST update
    When I run DB update: "INSERT INTO DNB_CRR_INTENDED_PRODUCT_LIST (CODE,DESCRIPTION,CUSTOMER_TYPE,ORGUNIT_CODE,RISK_LEVEL,RISK_SCORE) VALUES (<CODE>,<DESCRIPTION>,<CUSTOMER_TYPE>,<ORGUNIT_CODE>,<RISK_LEVEL>,<RISK_SCORE>)"

    Examples:
      | CODE  | DESCRIPTION                 | CUSTOMER_TYPE | ORGUNIT_CODE | RISK_LEVEL  | RISK_SCORE |
      | 'AC'  | 'Description AC'            | 'C'           | 'SHA'        | 'LOW'       | 10         |
      | 'AC'  | 'Description AC'            | 'P'           | 'SHA'        | 'LOW'       | 5          |
      | 'BET' | 'Money Transfer Business'   | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'BET' | 'Money Transfer Business'   | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'CA'  | 'Current Account'           | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'CA'  | 'Current Account'           | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'CBP' | 'Cross Border Payments'     | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'CBP' | 'Cross Border Payments'     | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'CC'  | 'Credit Card'               | 'C'           | 'SHA'        | 'INCREASED' | 60         |
      | 'CC'  | 'Credit Card'               | 'P'           | 'SHA'        | 'INCREASED' | 55         |
      | 'CSH' | 'Cash'                      | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'CSH' | 'Cash'                      | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'DMB' | 'DnB as main bank'          | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'DMB' | 'DnB as main bank'          | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'KRY' | 'Crypto Currencies'         | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'KRY' | 'Crypto Currencies'         | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'LC'  | 'Letter of Credit'          | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'LC'  | 'Letter of Credit'          | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'LE'  | 'Lending'                   | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'LE'  | 'Lending'                   | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'O'   | 'Other'                     | 'C'           | 'SHA'        | 'HIGH'      | 85         |
      | 'O'   | 'Other'                     | 'P'           | 'SHA'        | 'HIGH'      | 80         |
      | 'PBI' | 'Private Banking/Investors' | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'PBI' | 'Private Banking/Investors' | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'SA'  | 'Description SA'            | 'C'           | 'SHA'        | 'STANDARD'  | 30         |
      | 'SA'  | 'Description SA'            | 'P'           | 'SHA'        | 'STANDARD'  | 25         |
      | 'VZ'  | 'Unknown'                   | 'C'           | 'SHA'        | 'HIGH'      | 99         |
      | 'VZ'  | 'Unknown'                   | 'P'           | 'SHA'        | 'HIGH'      | 90         |

  @DNBPLATMIG-6294
  Scenario: Shared Lists refresh
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I logout from application

  @DNBPLATMIG-6294
  Scenario Outline: Sending RT messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "<number>" number of messages with name: "<message>"

    Examples:
      | login | password | number | message                                     |
      | admin | password | 1      | DNBPLATMIG-6294_Corp_test_msg_noProduct.xml |
      | admin | password | 1      | DNBPLATMIG-6294_Pers_test_msg_noProduct.xml |
      | admin | password | 1      | DNBPLATMIG-6294_Corp_test_msg.xml           |

  @DNBPLATMIG-6294
  Scenario Outline: GUI verification - No Intended Products information Customers
    When I log into application by login: "<login>" and password: "<password>"
    And I go to Customer with id: "<customer>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with part of label: "Product"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "<score1>" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I see value: "<description1>" in field: "cell_CDD_ContributionInfo_1" in the table

    Examples:
      | login | password | customer     | scenario                    | score1 | description1             |
      | admin | password | 929245459LF  | SC403 Intended Product Risk | 99     | Missing data field input |
      | admin | password | 121212121XYZ | SC403 Intended Product Risk | 90     | Missing data field input |

  @DNBPLATMIG-6294
  Scenario Outline: GUI verification - Customer with Intended Products reported
    When I log into application by login: "<login>" and password: "<password>"
    And I go to Customer with id: "<customer>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with part of label: "Product"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "Code: <code1>. Description: <description1>. Risk level: <risk_level1>. Risk score: <risk_score1>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"
    And I see value: "Code: <code2>. Description: <description2>. Risk level: <risk_level2>. Risk score: <risk_score2>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"
    And I see value: "Product code representing the highest detected risk level is: <code3>. The MAX of the contributions <max_score> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Intended relationship use(s):" and rowNo: "<rowNo>"

    Examples:
      | login | password | customer    | scenario                    | code1 | description1            | risk_level1 | risk_score1 | code2 | description2     | risk_level2 | risk_score2 | code3 | max_score | rowNo |
      | admin | password | 929292929LF | SC403 Intended Product Risk | BET   | Money Transfer Business | HIGH        | 85          | DMB   | DnB as main bank | STANDARD    | 30          | BET   | 85.0      | 1     |