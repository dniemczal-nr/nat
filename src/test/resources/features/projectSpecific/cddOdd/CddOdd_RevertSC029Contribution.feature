@all
@cdd_odd
@P2
@CDD_RevertSC032Contribution
Feature: [DNBPLATMIG-6173][CRR 2024] Revert SC032 contribution

  Background:
    Given I open environment

  @DNBPLATMIG-6167
  Scenario Outline: Clear DNB_EXT_SCORE_CONTRIB_AML data
    When I run DB update: "delete from DNB_EXT_SCORE_CONTRIB_AML where DNB_PARTYID = <DNB_PARTYID>"

    Examples:
      | DNB_PARTYID   |
      | 'FX123456789' |

  @DNBPLATMIG-6167
  Scenario Outline: Insert into DNB_EXT_SCORE_CONTRIB_AML
    When I run DB update: "INSERT INTO DNB_EXT_SCORE_CONTRIB_AML (CUSTOMER_SOURCE_UNIQUE_ID,DNB_PARTYID,SCORE_CONTRIBUTION,DESCRIPTION,DATA_LAST_CHANGED) VALUES (<CUSTOMER_SOURCE_UNIQUE_ID>,<DNB_PARTYID>,<SCORE_CONTRIBUTION>,<DESCRIPTION>,<DATA_LAST_CHANGED>)"

    Examples:
      | CUSTOMER_SOURCE_UNIQUE_ID | DNB_PARTYID   | SCORE_CONTRIBUTION | DESCRIPTION                                                                             | DATA_LAST_CHANGED |
      | 'LCGB123456789'           | 'FX123456789' | 'SC312d'           | 'LCGB SWEDEN/IRAQ, 11 000 NOK; LCGB IRAN/SWEDEN, 8 000 NOK; LCGB IRAN/IRAQ, 35 000 NOK' | CURRENT_TIMESTAMP |
      | 'LCDK123456789'           | 'FX123456789' | 'SC312d'           | 'LCGB SWEDEN/IRAQ, 11 000 NOK; LCGB IRAN/SWEDEN, 8 000 NOK; LCGB IRAN/IRAQ, 35 000 NOK' | CURRENT_TIMESTAMP |
      | 'AMNO123456789'           | 'FX123456789' | 'SC029'            | 'AMNO NORWAY/IRAQ, 211 000 NOK; AMNO IRAQ/NOWRAY, 35 000 NOK'                           | CURRENT_TIMESTAMP |

  @DNBPLATMIG-6167
  Scenario Outline: Verification on Customer screen
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customer_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Denmark LC" from dropdown list with id: "EIM_SearchCustomer__ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6167 Comment"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6167 Comment"
    Then I see value: "<value1>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"
    And I see value: "<value2>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"
    And I see value: "<value3>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"
    And I see value: "<value4>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"
    And I see value: "<value5>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"
    And I see value: "100" in field: "cell_DNB_CRR_WeightedContributionScore" in the table

    Examples:
      | login | password | customer_id | value1                       | value2                      | value3                     | value4                       | value5                      | first_value                                                                                                                                                                                   |
      | admin | password | 123456789   | LCGB SWEDEN/IRAQ, 11 000 NOK | LCGB IRAN/SWEDEN, 8 000 NOK | LCGB IRAN/IRAQ, 35 000 NOK | LCGB SWEDEN/IRAQ, 11 000 NOK | LCGB IRAN/SWEDEN, 8 000 NOK | A summary of the largest sums of transactions (in NOK) involving EU-regulatory high-risk countries as counter party address country/counter party bank address country in the last 12 months: |