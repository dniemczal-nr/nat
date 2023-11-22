@all
@ignore
@P2
@CDD_SC312dExtScoreContribution

  # ticket unpossible to test anymore due to DNBPLATMIG-5333

Feature: [CDD][P2][DNBPLATMIG-4140] Screen CDD ODD - SC312d - New Score Contribution – Transactions to regulatory high-risk countries

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4140_Queries
  Scenario: [AC S12] Running queries
    When I run DB update: "INSERT INTO DNB_EXT_SCORE_CONTRIB_AML (CUSTOMER_SOURCE_UNIQUE_ID, DNB_PARTYID, SCORE_CONTRIBUTION, DESCRIPTION, DATA_LAST_CHANGED) values ('PMNOtestQA1','testQA1','SC312d','PMNO SWEDEN/IRAQ, 11 000 NOK; PMNO IRAN/SWEDEN, 8 000 NOK; PMNO IRAN/IRAQ, 35 000 NOK',CURRENT_TIMESTAMP)"
    And I run DB update: "INSERT INTO DNB_EXT_SCORE_CONTRIB_AML (CUSTOMER_SOURCE_UNIQUE_ID, DNB_PARTYID, SCORE_CONTRIBUTION, DESCRIPTION, DATA_LAST_CHANGED) values ('PBNOtestQA1','testQA1','SC312d','PBNO SWEDEN/IRAQ, 211 000 NOK; PBNO IRAN/IRAQ, 5 000 NOK',CURRENT_TIMESTAMP)"

  @DNBPLATMIG-4140
  Scenario Outline: [AC S12] SC312d - New Score Contribution – Transactions to regulatory high-risk countries
    When I select menu option: "Scenario Manager - CDD->Shared List Management - Long Lists->ExternalScoreContribAML" to call screen
    Then I see following columns in section
      | COLUMN NAME               | SECTION NAME |
      | CUSTOMER_SOURCE_UNIQUE_ID | Results      |
      | DNB_PARTYID               | Results      |
      | SCORE_CONTRIBUTION        | Results      |
      | DESCRIPTION               | Results      |
      | DATA_LAST_CHANGED         | Results      |
    And I see following values in table
      | VALUE         | FIELD NAME                | ROW NUMBER | SECTION NAME |
      | <sourceID>    | CUSTOMER_SOURCE_UNIQUE_ID | <row>      | Results      |
      | testQA1       | DNB_PARTYID               | <row>      | Results      |
      | SC312d        | SCORE_CONTRIBUTION        | <row>      | Results      |
      | <description> | DESCRIPTION               | <row>      | Results      |
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer
    Then I see value: "SC312d Transactions involving EU-regulatory high-risk countries" in field: "pairRight fieldspan_DNB_CDD_GEO_OverridesActived  platformRedBackground"
    When I click on tab with part of label: "Geography"
    Then I see value: "A summary of the largest sums of transactions (in NOK) " in field: "ContributionInfo" in row: "1" in section id: "DNB_CDD_PillarGeoDetails_listTable"
    Then I see following values in table in section with following id
      | VALUE                                                                     | FIELD NAME            | ROW NUMBER | SECTION ID                         |
      | SC312d Transactions involving EU-regulatory high-risk countries           | ContributionCheckName | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | 100                                                                       | ContributionScore     | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | A summary of the largest sums of transactions (in NOK)                    | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | involving EU-regulatory high-risk countries as counter party              | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | address country/counter party bank address country in the last 12 months: | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | PMNO SWEDEN/IRAQ, 11 000 NOK                                              | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | PMNO IRAN/SWEDEN, 8 000 NOK                                               | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | PMNO IRAN/IRAQ, 35 000 NOK                                                | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | PBNO SWEDEN/IRAQ, 211 000 NOK                                             | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
      | PBNO IRAN/IRAQ, 5 000 NOK                                                 | ContributionInfo      | 1          | DNB_CDD_PillarGeoDetails_listTable |
    And I logout from application

    Examples:
      | custID   | description                                                                           | row | sourceID    |
      | test1QA1 | PBNO SWEDEN/IRAQ, 211 000 NOK; PBNO IRAN/IRAQ, 5 000 NOK                              | 1   | PBNOtestQA1 |
      | test2QA1 | PMNO SWEDEN/IRAQ, 11 000 NOK; PMNO IRAN/SWEDEN, 8 000 NOK; PMNO IRAN/IRAQ, 35 000 NOK | 2   | PMNOtestQA1 |



