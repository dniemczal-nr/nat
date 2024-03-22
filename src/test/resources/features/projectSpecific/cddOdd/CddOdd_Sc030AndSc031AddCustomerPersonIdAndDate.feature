@all
@cdd_odd
@P2
@CddOdd_Sc030Sc031AddCustPersIdDate

Feature: [CDDODD][P2][DNBPLATMIG-5517] CDD - SC030 & SC031 Add customer and contact person identifier and date

  Background:
    Given I open environment

    # Prerequirements
    # msg sent in prerequirements
    # Prerequirements exported to CddOdd_Prerequirements

    # Test

  @DNBPLATMIG-5517_1
  Scenario Outline: Subject tab validation
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Subjects"
    Then I check if customer with id: "<custID>" has a role: "SLFPEP" in rowNo: "1" on Customer Page
    And I check if customer with id: "<custID>" has a role: "SLFPEP" in rowNo: "2" on Customer Page
    And I check if customer with id: "<firstConnParty>" has a role: "FAMPEP" in rowNo: "1" on Customer Page
    And I check if customer with id: "<firstConnParty>" has a role: "DISP" in rowNo: "1" on Customer Page
    And I check if customer with id: "<secConnParty>" has a role: "BO" in rowNo: "1" on Customer Page
    And I logout from application

    Examples:
      | custID      | firstConnParty | secConnParty |
      | 123456789XX | 650000000X1    | 650000000X2  |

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