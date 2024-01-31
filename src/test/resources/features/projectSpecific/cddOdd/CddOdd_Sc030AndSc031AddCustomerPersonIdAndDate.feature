@all
@cdd_odd
@P2
@CddOdd_Sc030Sc031AddCustPersIdDate

Feature: [CDDODD][P2][DNBPLATMIG-5517] CDD - SC030 & SC031 Add customer and contact person identifier and date

  Background:
    Given I open environment

    # Prerequirements

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Sending message with a customer
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                     |
      | DNBPLATMIG-5517_Customer.xml |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_SBANKEN_SAR_LIST
    When I run DB update: "INSERT INTO DNB_CRR_SBANKEN_SAR_LIST (CUSTOMER_SOURCE_REF_ID,REPORT_DATE) VALUES ('<CUSTOMER_SOURCE_REF_ID>',TO_DATE('<REPORT_DATE>','<DATE_FORMAT>'))"

    Examples:
      | CUSTOMER_SOURCE_REF_ID | REPORT_DATE | DATE_FORMAT |
      | 650000000X1            | 08-OCT-21   | DD-MON-RR   |
      | 650000000X1            | 01-SEP-20   | DD-MON-RR   |
      | 650000000X1            | 01-01-2015  | DD-MM-YYYY  |
      | 650000000X2            | 01-OCT-22   | DD-MON-RR   |
      | 650000000X2            | 01-OCT-23   | DD-MON-RR   |
      | 123456789XX            | 20-OCT-21   | DD-MON-RR   |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_CONTRIBUTION_WEIGHTS
    When I run DB update: "INSERT INTO DNB_CRR_CONTRIBUTION_WEIGHTS (CHECK_CODE,CHECK_NAME,ORGUNIT_CODE,CUSTOMER_TYPE_CODE,RISK_WEIGHT) VALUES ('<CHECK_CODE>','<CHECK_NAME>','<ORGUNIT_CODE>','<CUSTOMER_TYPE_CODE>',<RISK_WEIGHT>)"

    Examples:
      | CHECK_CODE | CHECK_NAME                        | ORGUNIT_CODE | CUSTOMER_TYPE_CODE | RISK_WEIGHT |
      | SC030      | SC030 Sbanken SAR                 | SHA          | C                  | 1           |
      | SC030      | SC030 Sbanken SAR                 | SHA          | P                  | 1           |
      | SC031      | SC031 Connected Party Sbanken SAR | SHA          | C                  | 1           |
      | SC031      | SC031 Connected Party Sbanken SAR | SHA          | P                  | 1           |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_SBANKEN_SAR_HIT_LIST
    When I run DB update: "Insert into DNB_CRR_SBANKEN_SAR_HIT_LIST (CODE,DESCRIPTION,ORGUNIT_CODE,CUSTOMER_TYPE,RISK_SCORE) values ('<CODE>','<DESCRIPTION>','<ORGUNIT_CODE>','<CUSTOMER_TYPE>',<RISK_SCORE>)"

    Examples:
      | CODE | DESCRIPTION | ORGUNIT_CODE | CUSTOMER_TYPE | RISK_SCORE |
      | Y    | Yes         | SHA          | C             | 50         |
      | Y    | Yes         | SHA          | P             | 70         |
      | N    | No          | SHA          | C             | 0          |
      | N    | No          | SHA          | P             | 0          |

  @DNBPLATMIG-5517_Prerequirements
  Scenario: Refreshing lists
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    # Test

  @DNBPLATMIG-5517_1
  Scenario Outline: Subject tab validation
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Subjects"
    Then I see value: "650000000X1" in field: "CUSTOMER_SOURCE_REF_ID" in row: "3" in section name: "Customers"
    And I see value: "DISP" in field: "LINKED_AS" in row: "3" in section name: "Customers"
    And I see value: "FAMPEP" in field: "LINKED_AS" in row: "4" in section name: "Customers"
    And I see value: "650000000X1" in field: "CUSTOMER_SOURCE_REF_ID" in row: "4" in section name: "Customers"
    And I see value: "650000000X2" in field: "CUSTOMER_SOURCE_REF_ID" in row: "5" in section name: "Customers"
    And I see value: "BO" in field: "LINKED_AS" in row: "5" in section name: "Customers"
    And I logout from application

    Examples:
      | custID      |
      | 123456789XX |

  @DNBPLATMIG-5517_2
  Scenario: Select queries
    When I select all values from "DNB_CRR_SBANKEN_SAR_LIST" where "CUSTOMER_SOURCE_REF_ID in ('650000000X1','650000000X2','123456789XX')"
    And I select value: "ROLE_CODE, ROLE_DESCRIPTION, ORGUNIT_CODE, SCORING_SAR" from "DNB_SCREEN_SCORE_ROLE_RULES" where "ROLE_CODE IN ('FAMPEP', 'DISP', 'BO') AND ORGUNIT_CODE IN ('SHA', 'PBNO')"

  @DNBPLATMIG-5517_3
  Scenario Outline: Rescoring customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I see value: "<scenarioName>" in field: "cell_CDD_ContributionInfo" in the table
    And I see value: "ID: 650000000X1 Report Date: 01/09/2020" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I see value: "ID: 650000000X1 Report Date: 08/10/2021" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I see value: "ID: 650000000X2 Report Date: 01/10/2022" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I see value: "ID: 650000000X2 Report Date: 01/10/2023" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I logout from application

    Examples:
      | custID      | comment         | scenarioName                                                                              |
      | 123456789XX | DNBPLATMIG-5517 | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |

  @DNBPLATMIG-5517_4
  Scenario: Update query
    When I run DB update: "UPDATE DNB_SCREEN_SCORE_ROLE_RULES SET SCORING_SAR='N' WHERE ROLE_CODE='BO'"

  @DNBPLATMIG-5517_5
  Scenario: Select query
    When I select value: "ROLE_CODE, ROLE_DESCRIPTION, ORGUNIT_CODE, SCORING_SAR" from "DNB_SCREEN_SCORE_ROLE_RULES" where "ROLE_CODE IN ('FAMPEP', 'DISP', 'BO') AND ORGUNIT_CODE IN ('SHA', 'PBNO')"

  @DNBPLATMIG-5517_6
  Scenario Outline: Rescoring customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I see value: "<scenarioName>" in field: "cell_CDD_ContributionInfo" in the table
    And I see value: "ID: 650000000X1 Report Date: 01/09/2020" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I see value: "ID: 650000000X1 Report Date: 08/10/2021" in field: "cell_CDD_ContributionInfo" with multiple lines in the table with given first value: "<scenarioName>" and rowNo: "1"
    And I logout from application

    Examples:
      | custID      | comment                | scenarioName                                                                              |
      | 123456789XX | DNBPLATMIG-5517 vol. 2 | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |