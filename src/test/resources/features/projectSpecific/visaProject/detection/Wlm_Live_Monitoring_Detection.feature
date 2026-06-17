#mvn clean verify -Dcucumber.filter.tags=c -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_qa4

@LiveMonitoringDetection @Visa_Regression @Visa_Regression_Small
Feature: Validate B2BC Payment Fraud / Live Monitoring Detection Test

  Scenario Outline: Validate Live monitoring detection is working as Expected for Jira id "<jiraId>".
    Given I prepare request for live monitoring screening detection:
      | fieldName               | expectedValue             |
      | uniqueAction            | <uniqueAction>            |
      | uniqueTransactionType   | <uniqueTransactionType>   |
      | uniquePaymentType       | <uniquePaymentType>       |
      | uniqueAmount            | <uniqueAmount>            |
      | uniqueBaseAmt           | <uniqueBaseAmt>           |
      | uniqueRescreeningFlag   | <uniqueRescreeningFlag>   |
      | uniqueContraPaymentFlag | <uniqueContraPaymentFlag> |
      | uniqueEntityType        | <uniqueEntityType>        |
      | uniqueBic               | <uniqueBic>               |
      | uniqueId                | <uniqueId>                |
      | uniquePaymentDate       | <uniquePaymentDate>       |
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "LiveMonitoring" is "Alert" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter the results by "Payment ID" column with "" value
    Then I assert that description for a alert is coming as expected "<detectionDescription>"
    When I select the first available alert on My Alerts Page
    Then I assert detection details for live monitoring on Alert Details Page:
      | fieldName             | expectedValue          |
      | Scenario Name         | <scenarioName>         |
      | Score                 | <score>                |
      | Detection Description | <detectionDescription> |

    @Visa_Smoke
    Examples:
      | jiraId     | scenarioName                                                 | score     | detectionDescription                                                                   | uniqueAction | uniqueTransactionType | uniquePaymentType | uniqueAmount | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueBic  | uniqueId | uniquePaymentDate |
      | VSAML-2129 | B2BCLM01 High Focus List                                     | 4300.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 -                     | Original     | Original              | P2A               | 4300.76      | 4300.76       | false                 | false                   | PayerBank        | BIC_HF01   | PID_HF01 | 2025-12-01        |
      | VSAML-2141 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2500.01   | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.01 -   | Reversal     | Reversal              | PayIn             | 2500.01      | 2500.01       | true                  | true                    | PayerBank        | BIC_REJ_02 | ENTITY02 | 2025-07-20        |
      | VSAML-2151 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Beneficiary      | BIC_REJ_01 | ENTITY03 | 2025-09-01        |
      | VSAML-2164 | B2BCLM04 High Value Threshold breach                         | 200000000 | High Value Threshold Breach 2.0E8 -                                                    | Amendment    | Original              | D2A               | 200000000.00 | 200000000.00  | false                 | false                   | PayerBank        | BIC_HF01   | PID_HF01 | 2025-06-15        |
      | VSAML-2174 | B2BCLM05 Payment sent or received by Blocked Bank            | 1200000.0 | Either Sending or Receiving, or both, is a Blocked Bank 1200000.0 -                    | Original     | Original              | P2A               | 1200000.00   | 1200000.00    | false                 | false                   | PayerBank        | PBBIC900   | ENTITY01 | 2025-07-01        |
      | VSAML-2162 | B2BCLM06 Payment sent or received by Blocked Company         | 123.0     | Either Sending or Receiving, or both, is a Blocked Client 123.0 -                      | Reversal     | Original              | P2A               | 123.00       | 123.00        | false                 | false                   | Beneficiary      | PBBIC900   | ENTITY01 | 2025-06-15        |

    Examples:
      | jiraId     | scenarioName                                                 | score     | detectionDescription                                                                   | uniqueAction | uniqueTransactionType | uniquePaymentType | uniqueAmount | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueBic  | uniqueId            | uniquePaymentDate |
      | VSAML-2130 | B2BCLM01 High Focus List                                     | 1000.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 1000.76 -                     | Amendment    | Original              | P2A               | 1000.76      | 1000.76       | true                  | false                   | OriginatorBank   | BIC_HF02   | PID_HF              | 2022-12-01        |
      | VSAML-2131 | B2BCLM01 High Focus List                                     | 5000.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 5000.76 -                     | Original     | Original              | P2A               | 5000.76      | 5000.76       | false                 | false                   | BeneficiaryBank  | BIC_HF03   | PID_HF02            | 2025-12-01        |
      | VSAML-2132 | B2BCLM01 High Focus List                                     | 2000.9    | Entity(Sending/Receiving) is a High Focus Bank or Entity 2000.9 -                      | Original     | Original              | P2A               | 2000.90      | 2000.90       | false                 | true                    | UltimateDebtor   | BIC_HF03   | WAOPID123           | 2030-01-20        |
      | VSAML-2133 | B2BCLM01 High Focus List                                     | 4300.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 -                     | Amendment    | Original              | P2A               | 4300.76      | 4300.76       | false                 | true                    | CorporateOBO     | PBBIC144   | WAOPID01            | 2025-12-20        |
      | VSAML-2134 | B2BCLM01 High Focus List                                     | 4300.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 -                     | Original     | Original              | P2A               | 4300.76      | 4300.76       | false                 | true                    | BeneficiaryBank  | PBBIC211   | Payer               | 2025-12-20        |
      | VSAML-2135 | B2BCLM01 High Focus List                                     | 2200.1    | Entity(Sending/Receiving) is a High Focus Bank or Entity 2200.1 -                      | Amendment    | Original              | P2A               | 2200.10      | 2200.10       | false                 | false                   | OriginatorBank   | PBBIC300   | Payer               | 2025-12-20        |
      | VSAML-2136 | B2BCLM01 High Focus List                                     | 2500.1    | Entity(Sending/Receiving) is a High Focus Bank or Entity 2500.1 -                      | Original     | Original              | P2A               | 2500.10      | 2500.10       | false                 | false                   | CorporateOBO     | PBBIC400   | Payer               | 2022-12-31        |
      | VSAML-2137 | B2BCLM01 High Focus List                                     | 2300.9    | Entity(Sending/Receiving) is a High Focus Bank or Entity 2300.9 -                      | Amendment    | Original              | P2A               | 2300.90      | 2300.90       | false                 | true                    | UltimateDebtor   | PBBIC455   | Payer               | 2022-12-31        |
      | VSAML-2138 | B2BCLM01 High Focus List                                     | 4300.76   | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 -                     | Original     | Original              | P2A               | 4300.76      | 4300.76       | false                 | false                   | BeneficiaryBank  | PBBIC457   | Payer               | 2025-12-20        |
      | VSAML-2142 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2500.01   | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.01 -   | Reversal     | Reversal              | P2A               | 2500.01      | 2500.01       | true                  | true                    | PayerBank        | BIC_REJ_01 | ENTITY01            | 2025-06-15        |
      | VSAML-2143 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2500.9    | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.9 -    | Reversal     | Reversal              | D2A               | 2500.90      | 2500.90       | false                 | true                    | BeneficiaryBank  | BIC_REJ_01 | ENTITY03            | 2025-10-01        |
      | VSAML-2144 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2500.9    | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.9 -    | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | true                  | true                    | OriginatorBank   | BIC_REJ_02 | ENTITY02            | 2025-07-20        |
      | VSAML-2152 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | WalletOperator   | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2153 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Collections      | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2154 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Originator       | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2155 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Payer            | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2156 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Beneficiary      | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2158 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2500.9    | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Reversal     | Reversal              | P2A               | 2500.90      | 2500.90       | false                 | true                    | Beneficiary      | BIC_REJ_01 | ENTITY03            | 2025-09-01        |
      | VSAML-2163 | B2BCLM06 Payment sent or received by Blocked Company         | 25000000  | Either Sending or Receiving, or both, is a Blocked Client 2.5E7 -                      | Reversal     | Reversal              | P2A               | 25000000.00  | 25000000.00   | false                 | false                   | Payer            | OBBIC005   | ENTITY02            | 2025-06-15        |
      | VSAML-2165 | B2BCLM04 High Value Threshold breach                         | 25000000  | High Value Threshold Breach 2.5E7 -                                                    | Original     | Original              | P2A               | 25000000.00  | 25000000.00   | false                 | false                   | OriginatorBank   | BIC_HF02   | PID_HF              | 2025-09-10        |
      | VSAML-2171 | B2BCLM04 High Value Threshold breach                         | 21000000  | High Value Threshold Breach 2.1E7 -                                                    | Amendment    | Original              | PayIn             | 21000000.00  | 21000000.00   | false                 | false                   | BeneficiaryBank  | BIC_HF03   | PID_HF02            | 2025-12-20        |
      | VSAML-2172 | B2BCLM04 High Value Threshold breach                         | 210000000 | High Value Threshold Breach 2.1E8 -                                                    | Amendment    | Original              | D2A               | 210000000.00 | 210000000.00  | false                 | false                   | PayerBank        | BIC_HF01   | PID_HF01            | 2025-06-15        |
      | VSAML-2173 | B2BCLM04 High Value Threshold breach                         | 350000000 | High Value Threshold Breach 3.5E8 -                                                    | Original     | Original              | P2A               | 350000000.00 | 350000000.00  | false                 | false                   | OriginatorBank   | HVTBIC01   | PID_TC10_PAYERBANKn | 2025-06-15        |
      | VSAML-2175 | B2BCLM05 Payment sent or received by Blocked Bank            | 2300000.0 | Either Sending or Receiving, or both, is a Blocked Bank 2300000.0 -                    | Amendment    | Original              | D2A               | 2300000.00   | 2300000.00    | false                 | false                   | OriginatorBank   | OBBIC005   | ENTITY02            | 2025-07-01        |
      | VSAML-2176 | B2BCLM05 Payment sent or received by Blocked Bank            | 1500000.0 | Either Sending or Receiving, or both, is a Blocked Bank 1500000.0 -                    | Original     | Original              | D2A               | 1500000      | 1500000       | false                 | false                   | BeneficiaryBank  | BBBIC108   | ENTITY11            | 2025-07-01        |
      | VSAML-2177 | B2BCLM05 Payment sent or received by Blocked Bank            | 350000000 | Either Sending or Receiving, or both, is a Blocked Bank 3.5E8 -                        | Original     | Original              | PayIn             | 350000000.00 | 350000000.00  | false                 | false                   | OriginatorBank   | BBBIC108   | PID_TC10_PAYERBANK  | 2025-06-15        |
      | VSAML-2182 | B2BCLM06 Payment sent or received by Blocked Company         | 2000000.0 | Either Sending or Receiving, or both, is a Blocked Client 2000000.0 -                  | Original     | Original              | P2A               | 2000000.00   | 2000000.00    | false                 | false                   | Payer            | BIC512     | ENTITY01            | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1800000.0 | Either Sending or Receiving, or both, is a Blocked Client 1800000.0 -                  | Original     | Original              | D2A               | 1800000.00   | 1800000.00    | false                 | false                   | Originator       | BIC000     | ENTITY08            | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1600000.0 | Either Sending or Receiving, or both, is a Blocked Client 1600000.0 -                  | Original     | Original              | D2A               | 1600000.00   | 1600000.00    | false                 | false                   | Beneficiary      | BBBIC108   | ENTITY11            | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1750000.0 | Either Sending or Receiving, or both, is a Blocked Client 1750000.0 -                  | Original     | Original              | P2A               | 1750000.00   | 1750000.00    | false                 | false                   | Collections      | OBBIC005   | ENTITY02            | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1550000.0 | Either Sending or Receiving, or both, is a Blocked Client 1550000.0 -                  | Original     | Original              | D2A               | 1550000.00   | 1550000.00    | false                 | false                   | CorporateOBO     | BIC514     | ENTITY99            | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1400000.0 | Either Sending or Receiving, or both, is a Blocked Client 1400000.0 -                  | Original     | Original              | D2A               | 1400000.00   | 1400000.00    | false                 | false                   | UltimateDebtor   | BIC000     | ULDBID123           | 2025-07-01        |
      | VSAML-2183 | B2BCLM06 Payment sent or received by Blocked Company         | 1650000.0 | Either Sending or Receiving, or both, is a Blocked Client 1650000.0 -                  | Original     | Original              | PayIn             | 1650000.00   | 1650000.00    | false                 | false                   | WalletOperator   | BBBIC108   | ENTITY07            | 2025-07-01        |

#  @Visa_Smoke
#  Scenario Outline: Validate Live monitoring Person to Person detection is working as Expected for Jira id "<jiraId>".
#    Given I prepare request for live monitoring screening Person to Person detection:
#      | fieldName               | expectedValue             |
#      | uniqueTransactionType   | <uniqueTransactionType>   |
#      | uniquePaymentType       | <uniquePaymentType>       |
#      | uniqueBaseAmt           | <uniqueBaseAmt>           |
#      | uniqueRescreeningFlag   | <uniqueRescreeningFlag>   |
#      | uniqueContraPaymentFlag | <uniqueContraPaymentFlag> |
#      | uniqueEntityType        | <uniqueEntityType>        |
#      | uniqueId                | <uniqueId>                |
#      | uniquePaymentDate       | <uniquePaymentDate>       |
#      | uniqueEntitySubType     | <uniqueEntitySubType>     |
#
#    When I send post request to caas API endpoint
#    Then I validate status code is "200"
#    And I assert that status for alert type "LiveMonitoring" is "Alert" in response
#    Given I open NetReveal Environment
#    And I log into NetReveal as "admin"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
#      | field     | value      |
#      | Date From | 01/02/2026 |
#    And I filter the results by "Payment ID" column with "" value
#    Then I assert that description for a alert is coming as expected "<detectionDescription>"
#    When I select the first available alert on My Alerts Page
#    Then I assert detection details for live monitoring on Alert Details Page:
#      | fieldName             | expectedValue          |
#      | Scenario Name         | <scenarioName>         |
#      | Score                 | <score>                |
#      | Detection Description | <detectionDescription> |
#
#    Examples:
#      | jiraId     | scenarioName                      | score   | detectionDescription                     | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueEntitySubType |
#      | VSAML-2187 | B2BCLM07 Person to person Payment | 20000.0 | Person to Person Payment (P2P) 20000.0 - | Original              | P2A               | 20000.00      | false                 | false                   | Payer            | ENTITY001 | 2025-08-01        | INDIVIDUAL          |
#      | VSAML-2188 | B2BCLM07 Person to person Payment | 50000.0 | Person to Person Payment (P2P) 50000.0 - | Original              | D2A               | 50000.00      | true                  | false                   | Originator       | ENTITY009 | 2025-08-02        | INDIVIDUAL          |
#      | VSAML-2189 | B2BCLM07 Person to person Payment | 9800.0  | Person to Person Payment (P2P) 9800.0 -  | Original              | PayIn             | 9800.00       | false                 | false                   | Beneficiary      | ENTITY009 | 2025-08-03        | INDIVIDUAL          |
#      | VSAML-2192 | B2BCLM07 Person to person Payment | 9800.0  | Person to Person Payment (P2P) 9800.0 -  | Original              | VDA               | 9800.00       | false                 | false                   | Beneficiary      | ENTITY009 | 2025-08-03        | INDIVIDUAL          |
#      | VSAML-2192 | B2BCLM07 Person to person Payment | 9800.0  | Person to Person Payment (P2P) 9800.0 -  | Original              | VDW               | 9800.00       | false                 | false                   | Originator       | ENTITY009 | 2025-08-03        | INDIVIDUAL          |
#      | VSAML-2192 | B2BCLM07 Person to person Payment | 9800.0  | Person to Person Payment (P2P) 9800.0 -  | Original              | VDDA              | 9800.00       | false                 | false                   | Payer            | ENTITY009 | 2025-08-03        | INDIVIDUAL          |

  Scenario Outline: Validate Live monitoring Sanctioned Countries detection is working as Expected for Jira id "<jiraId>".
    Given I prepare request for live monitoring screening Sanctioned Countries detection:
      | fieldName               | expectedValue             |
      | uniqueTransactionType   | <uniqueTransactionType>   |
      | uniquePaymentType       | <uniquePaymentType>       |
      | uniqueBaseAmt           | <uniqueBaseAmt>           |
      | uniqueRescreeningFlag   | <uniqueRescreeningFlag>   |
      | uniqueContraPaymentFlag | <uniqueContraPaymentFlag> |
      | uniqueEntityType        | <uniqueEntityType>        |
      | uniqueId                | <uniqueId>                |
      | uniquePaymentDate       | <uniquePaymentDate>       |
      | uniqueAddressCountry    | <uniqueAddressCountry>    |

    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "LiveMonitoring" is "Alert" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter the results by "Payment ID" column with "" value
    Then I assert that description for a alert message is coming as expected "<detectionDescription>"
    When I select the first available alert on My Alerts Page
    Then I assert detection details for live monitoring Sanctioned on Alert Details Page:
      | fieldName             | expectedValue          |
      | Scenario Name         | <scenarioName>         |
      | Score                 | <score>                |
      | Detection Description | <detectionDescription> |

    @Visa_Smoke
    Examples:
      | jiraId     | scenarioName                  | score | detectionDescription                     | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueAddressCountry |
      | VSAML-2193 | B2BCLM08 Sanctioned Countries | 750   | B2BCLM08 Sanctioned Countries: 200000.99 | Original              | P2A               | 200000.99     | false                 | false                   | WalletOperator   | ENTITY001 | 2022-12-31        | IR                   |

    Examples:
      | jiraId     | scenarioName                  | score | detectionDescription                     | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueAddressCountry |
      | VSAML-2194 | B2BCLM08 Sanctioned Countries | 500   | B2BCLM08 Sanctioned Countries: 125000.99 | Original              | D2A               | 125000.99     | false                 | false                   | WalletOperator   | ENTITY002 | 2025-12-31        | CN                   |
      | VSAML-2195 | B2BCLM08 Sanctioned Countries | 250   | B2BCLM08 Sanctioned Countries: 50000.99  | Original              | P2A               | 50000.99      | false                 | false                   | UltimateDebtor   | ENTITY003 | 2025-12-31        | AF                   |
      | VSAML-2196 | B2BCLM08 Sanctioned Countries | 250   | B2BCLM08 Sanctioned Countries: 10000.99  | Original              | D2A               | 10000.99      | false                 | false                   | UltimateDebtor   | ENTITY004 | 2025-12-31        | NO                   |
      | VSAML-2197 | B2BCLM08 Sanctioned Countries | 500   | B2BCLM08 Sanctioned Countries: 5000.99   | Original              | P2A               | 5000.99       | false                 | false                   | UltimateDebtor   | ENTITY005 | 2025-12-31        | PL                   |
      | VSAML-2198 | B2BCLM08 Sanctioned Countries | 500   | B2BCLM08 Sanctioned Countries: 5000.99   | Original              | P2A               | 5000.99       | false                 | false                   | UltimateDebtor   | ENTITY005 | 2025-12-31        | PL                   |
      | VSAML-2199 | B2BCLM08 Sanctioned Countries | 500   | B2BCLM08 Sanctioned Countries: 5000.99   | Original              | P2A               | 5000.99       | false                 | false                   | WalletOperator   | ENTITY005 | 2025-12-31        | PL                   |
      #| VSAML-2200 | Alredy covered individually   | 500   | B2BCLM08 Sanctioned Countries: 5000.99   | Original              | P2A               | 5000.99       | false                 | false                   | WalletOperator   | ENTITY005 | 2025-12-31        | PL                   |

  Scenario Outline: Validate Live monitoring Prohibited Industry detection is working as Expected for Jira id "<jiraId>".
    Given I prepare request for live monitoring screening Prohibited Industry detection:
      | fieldName                 | expectedValue               |
      | uniqueTransactionType     | <uniqueTransactionType>     |
      | uniquePaymentType         | <uniquePaymentType>         |
      | uniqueBaseAmt             | <uniqueBaseAmt>             |
      | uniqueRescreeningFlag     | <uniqueRescreeningFlag>     |
      | uniqueContraPaymentFlag   | <uniqueContraPaymentFlag>   |
      | uniqueEntityType          | <uniqueEntityType>          |
      | uniqueId                  | <uniqueId>                  |
      | uniquePaymentDate         | <uniquePaymentDate>         |
      | uniqueprmyIndustryClsfnCd | <uniqueprmyIndustryClsfnCd> |

    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "LiveMonitoring" is "Alert" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter the results by "Payment ID" column with "" value
    Then I assert that description for a alert is coming as expected "<detectionDescription>"
    When I select the first available alert on My Alerts Page
    Then I assert detection details for live monitoring on Alert Details Page:
      | fieldName             | expectedValue          |
      | Scenario Name         | <scenarioName>         |
      | Score                 | <score>                |
      | Detection Description | <detectionDescription> |

    @Visa_Smoke
    Examples:
      | jiraId     | scenarioName                 | score    | detectionDescription                                                                             | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueprmyIndustryClsfnCd |
      | VSAML-2204 | B2BCLM09 Prohibited industry | 10000.99 | Primary industry classification code of the entity is on the prohibited_industry_list 10000.99 - | Original              | P2A               | 10000.99      | false                 | false                   | Payer            | ENTITY011 | 2025-08-01        | 111419                    |

    Examples:
      | jiraId     | scenarioName                 | score    | detectionDescription                                                                             | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueprmyIndustryClsfnCd |
      | VSAML-2205 | B2BCLM09 Prohibited industry | 5000.99  | Primary industry classification code of the entity is on the prohibited_industry_list 5000.99 -  | Original              | D2A               | 5000.99       | false                 | false                   | Originator       | ENTITY012 | 2025-08-02        | 713990                    |
      | VSAML-2206 | B2BCLM09 Prohibited industry | 2500.99  | Primary industry classification code of the entity is on the prohibited_industry_list 2500.99 -  | Original              | P2A               | 2500.99       | false                 | false                   | Beneficiary      | ENTITY013 | 2025-08-03        | 812990                    |
      | VSAML-2207 | B2BCLM09 Prohibited industry | 1000.99  | Primary industry classification code of the entity is on the prohibited_industry_list 1000.99 -  | Original              | D2A               | 1000.99       | false                 | false                   | Collections      | ENTITY014 | 2025-08-04        | 453998                    |
      | VSAML-2208 | B2BCLM09 Prohibited industry | 500.99   | Primary industry classification code of the entity is on the prohibited_industry_list 500.99 -   | Original              | P2A               | 500.99        | false                 | false                   | CorporateOBO     | ENTITY015 | 2025-08-05        | 522320                    |
      | VSAML-2209 | B2BCLM09 Prohibited industry | 250.99   | Primary industry classification code of the entity is on the prohibited_industry_list 250.99 -   | Original              | D2A               | 250.99        | false                 | false                   | UltimateDebtor   | ENTITY016 | 2025-08-06        | 451120                    |
      | VSAML-2210 | B2BCLM09 Prohibited industry | 100.99   | Primary industry classification code of the entity is on the prohibited_industry_list 100.99 -   | Original              | P2A               | 100.99        | false                 | false                   | WalletOperator   | ENTITY017 | 2025-08-07        | 522390                    |
      #| VSAML-2211 | Already covered individually | 101.0   | Primary industry classification code of the entity is on the prohibited_industry_list 100.99 -   | Original              | P2A               | 100.99        | false                 | false                   | WalletOperator   | ENTITY017 | 2025-08-07        | 522390                    |