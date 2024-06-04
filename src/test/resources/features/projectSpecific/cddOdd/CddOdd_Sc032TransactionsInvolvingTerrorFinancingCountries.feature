@all
#@cdd_odd
@P1
@cddOdd_Sc032TransactionInvolvingTerrorFinancingCountries

Feature: [DNBPLATMIG-5897][CRR2024][NEW] SC032 Transactions involving terror-financing countries

  # NOT READY YET
  
    # Prerequirements

  @DNBPLATMIG-5897_Prerequirements
  Scenario Outline: Prerequirements - running db update
    When I run DB update: "INSERT INTO DNB_EXT_SCORE_CONTRIB_AML (CUSTOMER_SOURCE_UNIQUE_ID,DNB_PARTYID,SCORE_CONTRIBUTION,DESCRIPTION,DATA_LAST_CHANGED) values ('<CUSTOMER_SOURCE_UNIQUE_ID>','<DNB_PARTYID>','<SCORE_CONTRIBUTION>','<DESCRIPTION>',(<DATA_LAST_CHANGED>))"

    Examples:
      | CUSTOMER_SOURCE_UNIQUE_ID | DNB_PARTYID | SCORE_CONTRIBUTION | DESCRIPTION                                                                                      | DATA_LAST_CHANGED                               |
      | LCGB123456789             | FX123456789 | SC032              | LCGB SWEDEN/AFGHANISTAN, 11 000 NOK; LCGB PAKISTAN/SWEDEN, 8 000 NOK; LCGB IRAN/IRAQ, 35 000 NOK | SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL |
      | LCDK123456789             | FX123456789 | SC032              | LCDK IRAQ/NORWAY 150 000 NOK; LCDK PAKISTAN/SWEDEN, 35 000 NOK                                   | SELECT TO_TIMESTAMP(TO_CHAR(SYSDATE)) FROM DUAL |

  @DNBPLATMIG-5897
  Scenario Outline: Validation of SC302 triggering and risk
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    And I see line of information with text: "A summary of the largest sums of transactions (in NOK) involving terror-financing countries as counter party address country/counter party bank address country in the last 12 months:" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB SWEDEN/AFGHANISTAN, 11 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB PAKISTAN/SWEDEN, 8 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB IRAN/IRAQ, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK IRAQ/NORWAY 150 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK PAKISTAN/SWEDEN, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see score: "100" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see value: "High" in field: "pairRight fieldspan_CDD_AssignedRiskLevel"

    Examples:
      | custID             | orgUnit    | rescoreComment  |
      | 123456789          | Denmark LC | DNBPLATMIG-5897 |
      | PBNODNBPLATMIG5897 | Norway PB  | DNBPLATMIG-5897 |

    # To Do - Checking rescoring in JMS Tool skipped

  @DNBPLATMIG-5897
  Scenario Outline: Running db update
    When I run DB update: "UPDATE CUSTOMER_DYNAMIC SET DNB_RESCORE_FLAG='<DNB_RESCORE_FLAG>' WHERE CUSTOMER_ID IN ('<firstCust>','<secondCust>')"

    Examples:
      | DNB_RESCORE_FLAG | firstCust     | secondCust         |
      | Y                | LCDK123456789 | PBNODNBPLATMIG5897 |

  @DNBPLATMIG-5897
  Scenario: Batch processing
    When I send ssh command: "bash /opt/netreveal/dnb_qa_batch_1/PF_Scripts/RunCDD.sh"

  @DNBPLATMIG-5897
  Scenario Outline: Validation of Batch processing
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    Then I see value: "KVH" in field: "cell_CDD_PerformedBy" in the table
    And I see line of information with text: "A summary of the largest sums of transactions (in NOK) involving terror-financing countries as counter party address country/counter party bank address country in the last 12 months:" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB SWEDEN/AFGHANISTAN, 11 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB PAKISTAN/SWEDEN, 8 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB IRAN/IRAQ, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK IRAQ/NORWAY 150 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK PAKISTAN/SWEDEN, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see score: "100" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see value: "High" in field: "pairRight fieldspan_CDD_AssignedRiskLevel"
    And I logout from application

    Examples:
      | custID             | orgUnit    |
      | 123456789          | Denmark LC |
      | PBNODNBPLATMIG5897 | Norway PB  |

  @DNBPLATMIG-5897
  Scenario Outline: Validation of Batch processing
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "SC032 Transactions involving terror-financing countries" from dropdown list with name: "CHECK_NAME"
    Examples:
      |  |


