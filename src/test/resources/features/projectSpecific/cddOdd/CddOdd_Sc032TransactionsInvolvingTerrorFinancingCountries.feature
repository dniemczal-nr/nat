@all
@cdd_odd
@P1
@cddOdd_Sc032TransactionInvolvingTerrorFinancingCountries

Feature: [DNBPLATMIG-5897][CRR2024][NEW] SC032 Transactions involving terror-financing countries

  # Feature file not relevant anymore due to DNBPLATMIG-6173
  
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
      | custID        | orgUnit    | rescoreComment  |
      | 123456789     | Denmark LC | DNBPLATMIG-5897 |
      | PBNO5015016PP | Norway PB  | DNBPLATMIG-5897 |

    # Skipping part of validation in JMS Tool and running RunCDD.sh script

  @DNBPLATMIG-5897
  Scenario Outline: Searching for alert where SC302 is triggered and storing its ID
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<riskContribution>" from dropdown list with name: "CHECK_NAME"
    And I click button with label: "Search"
    Then I see value: "<riskContribution>" in field: "CDD_SCENARIO" in the table
    And I see link with field: "" and text: "<custName>"
    # Getting alert ID
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page

    Examples:
      | riskContribution                                        | custName        |
      | SC032 Transactions involving terror-financing countries | Bartek Szymocha |

  @DNBPLATMIG-5897
  Scenario Outline: Validation of SC302 alert
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see value: "<riskContribution>" in field: "pairRight fieldspan_DNB_CDD_OverridesActived  platformRedBackground"
    When I click on tab with label: "Override (X)"
    And I see line of information with text: "A summary of the largest sums of transactions (in NOK) involving terror-financing countries as counter party address country/counter party bank address country in the last 12 months:" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB SWEDEN/AFGHANISTAN, 11 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB PAKISTAN/SWEDEN, 8 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCGB IRAN/IRAQ, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK IRAQ/NORWAY 150 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page
    And I see line of information with text: "LCDK PAKISTAN/SWEDEN, 35 000 NOK" under scenario with name: "SC032 Transactions involving terror-financing countries" on CDD Risk Page

    Examples:
      | riskContribution                                        |
      | SC032 Transactions involving terror-financing countries |

  @DNBPLATMIG-5897
  Scenario Outline: Searching for alert CDD Alerts Risk Contributions Page
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->CDD Alerts Risk Contributions" to call screen
    # Validation if there are any
    Then I click on the bar with label: "<riskContribution>" on the chart with the title: "Number of Alerts by Detection Scenarios"
    # Selecting SC032 from tokenized list
    When I select value: "<riskContribution>" from tokenized list with name: "DNB_CDD_EIM__RiskContributionsSearch_tokenised_dropdown_DNB_CDD_AlertsDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    Then I see value: "<riskContribution>" in field: "dc-table-column _" in the table
    And I see link with field: "" and text: "<custName>"

    Examples:
      | riskContribution                                        | custName        |
      | SC032 Transactions involving terror-financing countries | Bartek Szymocha |


