@all
@cdd_odd
@P1
@cddOdd_Sc032TransactionInvolvingTerrorFinancingCountries
@alamakota1

Feature: [DNBPLATMIG-5897][CRR2024][NEW] SC032 Transactions involving terror-financing countries

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Prerequirements

  @DNBPLATMIG-5897_Prerequirements
  Scenario Outline: Prerequirements - running db update
    When I run DB update: "INSERT INTO DNB_EXT_SCORE_CONTRIB_AML (CUSTOMER_SOURCE_UNIQUE_ID,DNB_PARTYID,SCORE_CONTRIBUTION,DESCRIPTION,DATA_LAST_CHANGED) values ('<CUSTOMER_SOURCE_UNIQUE_ID>','<DNB_PARTYID>','<SCORE_CONTRIBUTION>','<DESCRIPTION>',(<DATA_LAST_CHANGED>))"

    Examples:
      | CUSTOMER_SOURCE_UNIQUE_ID | DNB_PARTYID | SCORE_CONTRIBUTION | DESCRIPTION                                                    | DATA_LAST_CHANGED                               |
      #| LCGB123456789             | FX123456789 | SC032              | LCGB SWEDEN/AFGHANISTAN, 11 000 NOK; LCGB PAKISTAN/SWEDEN, 8 000 NOK; LCGB IRAN/IRAQ, 35 000 NOK | SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL |
      #| LCDK123456789             | FX123456789 | SC032              | LCDK IRAQ/NORWAY 150 000 NOK; LCDK PAKISTAN/SWEDEN, 35 000 NOK                                   | SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL |
      | DNBPLATMIG5897            | FX123456789 | SC032              | LCDK IRAQ/NORWAY 150 000 NOK; LCDK PAKISTAN/SWEDEN, 35 000 NOK | SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL |

  @DNBPLATMIG-5897
  Scenario Outline: Validation of Channel tab
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    Examples:
      | custID         | orgUnit    | rescoreComment  |
      | DNBPLATMIG5897 | Denmark LC | DNBPLATMIG-5897 |
