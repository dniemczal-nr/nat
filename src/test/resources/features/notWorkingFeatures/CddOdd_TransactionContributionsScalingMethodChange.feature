@all
#@cdd_odd
@P1
@CddOdd_ContributionsScalingMethodChange

Feature: [CRR2024] Transaction contributions scaling method change

  # Problem with refreshing materialized view

  @DNBPLATMIG-5825
  Scenario Outline: Perform inserts into database
    When I run DB update: "Insert into DNB_EXT_SCORE_TRANSACTIONS (CUSTOMER_SOURCE_UNIQUE_ID,DNB_PARTYID,SCORE_CONTRIBUTION,SCORE_CONTRIBUTION_NAME,SCORE_CONTRIBUTION_VALUE,UNIT,AGGREGATION_UNIT,AGGREGATION_TYPE,EVENT_TRIGGER,AGGREGATION_PERIOD,AGG_QUERY_TIMESTAMP,AGG_FROM_TIMESTAMP,AGG_TO_TIMESTAMP,DESCRIPTION_SHORT,DESCRIPTION_LONG,DELETED) values(<CUSTOMER_SOURCE_UNIQUE_ID>,<DNB_PARTYID>,<SCORE_CONTRIBUTION>,<SCORE_CONTRIBUTION_NAME>,<SCORE_CONTRIBUTION_VALUE>,<UNIT>,<AGGREGATION_UNIT>,<AGGREGATION_TYPE>,<EVENT_TRIGGER>,<AGGREGATION_PERIOD>,<AGG_QUERY_TIMESTAMP>,<AGG_FROM_TIMESTAMP>,<AGG_TO_TIMESTAMP>,<DESCRIPTION_SHORT>,<DESCRIPTION_LONG>,<DELETED>)"
    Examples:
      | CUSTOMER_SOURCE_UNIQUE_ID | DNB_PARTYID | SCORE_CONTRIBUTION | SCORE_CONTRIBUTION_NAME                             | SCORE_CONTRIBUTION_VALUE | UNIT  | AGGREGATION_UNIT | AGGREGATION_TYPE | EVENT_TRIGGER | AGGREGATION_PERIOD | AGG_QUERY_TIMESTAMP                                                    | AGG_FROM_TIMESTAMP                                                     | AGG_TO_TIMESTAMP                                                       | DESCRIPTION_SHORT | DESCRIPTION_LONG | DELETED |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC511'            | 'SC511 sum of international transactions in'        | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC516'            | 'SC516 sum of crypto transactions out'              | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC502'            | 'SC502 Sum of total transaction amount out'         | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC503'            | 'SC503 max transaction amount in'                   | 700000                   | 'NOK' | 'MONTH'          | 'Max'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC504'            | 'SC504 Max transaction amount out'                  | 700000                   | 'NOK' | 'MONTH'          | 'Max'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC505'            | 'SC505 num active days in'                          | 700000                   | 'NOK' | 'MONTH'          | 'Count'          | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC506'            | 'SC506 num active days out'                         | 700000                   | 'NOK' | 'MONTH'          | 'Count'          | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC507'            | 'SC507 num transactions in'                         | 700000                   | 'NOK' | 'MONTH'          | 'Count'          | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC507'            | 'SC507 num transactions in'                         | 700000                   | 'NOK' | 'MONTH'          | 'Count'          | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC508'            | 'SC508 num transactions out'                        | 700000                   | 'NOK' | 'MONTH'          | 'Count'          | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC509'            | 'SC509 sum of cash transaction amount in'           | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC510'            | 'SC510 sum of cash transaction amount out'          | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC512'            | 'SC512 sum of international transactions out'       | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC513'            | 'SC513 sum of remittance services transactions in'  | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC514'            | 'SC514 sum of remittance services transactions out' | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC501'            | 'SC501 Sum of total transaction amount in'          | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |
      | 'DNNODNBPLATMIG5825'      | 'FX501516a' | 'SC515'            | 'SC515 sum of crypto transactions in'               | 700000                   | 'NOK' | 'MONTH'          | 'Sum'            | 'XXX'         | 12                 | to_timestamp('11-MAY-23 13.02.26.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('01-MAY-22 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | to_timestamp('30-APR-23 00.00.00.000000000','DD-MON-RR HH24.MI.SSXFF') | 'desc short'      | 'desc long'      | 'N'     |

  @DNBPLATMIG-5825
  Scenario Outline: Refresh materialized view
    When I refresh materialized view MV_DNB_EXT_AGG_TRX using workaround
    #When I refresh materialized view with name: "<view_name>"
    Examples:
      | view_name          |
      | MV_DNB_EXT_AGG_TRX |

    #ToDo
  #Check method to refresh materialized views - it seems it's not working

  @DNBPLATMIG-5825
  Scenario Outline: Rescore and check values in Transactions tab
    When I open environment
    And I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "DNNODNBPLATMIG5825"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    When I click on tab with label: "Transactions (X)"
    Then I see line of information with text: "<value>" under scenario with name: "SC509 Sum of cash transaction amount in" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC510 Sum of cash transaction amount out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC516 Sum of crypto transactions out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC514 Sum of remittance services transactions out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC515 Sum of crypto transactions in" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC513 Sum of remittance services transactions in" on CDD Risk Page

    Examples:
      | user  | password | comment         | value                    |
      | admin | password | DNBPLATMIG-5825 | Scaled risk value: 19.42 |

  @DNBPLATMIG-5825
  Scenario: Perform inserts into database
    When I run DB update: "update DNB_EXT_SCORE_TRANSACTIONS set SCORE_CONTRIBUTION_VALUE = 100 where customer_source_unique_id = 'DNNODNBPLATMIG5825'"
    Then I refresh materialized view with name: "MV_DNB_EXT_AGG_TRX"

  @DNBPLATMIG-5825
  Scenario Outline: Rescore and check values in Transactions tab
    When I open environment
    And I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "DNNODNBPLATMIG5825"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    When I click on tab with label: "Transactions (X)"
    Then I see line of information with text: "<value>" under scenario with name: "SC509 Sum of cash transaction amount in" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC510 Sum of cash transaction amount out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC516 Sum of crypto transactions out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC514 Sum of remittance services transactions out" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC515 Sum of crypto transactions in" on CDD Risk Page
    And I see line of information with text: "<value>" under scenario with name: "SC513 Sum of remittance services transactions in" on CDD Risk Page

    Examples:
      | user  | password | comment           | value                   |
      | admin | password | DNBPLATMIG-5825_2 | Scaled risk value: 6.66 |