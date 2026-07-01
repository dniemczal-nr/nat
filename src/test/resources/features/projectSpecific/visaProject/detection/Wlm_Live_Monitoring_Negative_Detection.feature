#mvn clean verify -Dcucumber.filter.tags=@LiveMonitoringDetectionNegative -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@LiveMonitoringDetection @Visa_Regression @Negative_Scenario @Visa_Regression_Small @LMDetectionNegative
Feature: Validate alert is not creating for B2BC Payment Fraud / Live Monitoring Detection Test Scenario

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
    And I assert that status for alert type "LiveMonitoring" is "Approved" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page

    Examples:
      | jiraId     | scenarioName                                                 | score       | detectionDescription                                                                   | uniqueAction | uniqueTransactionType | uniquePaymentType | uniqueAmount | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueBic   | uniqueId    | uniquePaymentDate |
      | VSAML-2140 | B2BCLM01 High Focus List                                     | 4301.0      | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 -                     | Original     | Original              | P2A               | 4300.76      | 4300.76       | false                 | false                   | PayerBank        | BIC_NM01    | PID_NM01    | 2025-12-01        |
      | VSAML-2139 | B2BCLM01 High Focus List                                     | 1001.0      | Entity(Sending/Receiving) is a High Focus Bank or Entity 1000.76 -                     | Amendment    | Original              | P2A               | 1000.76      | 1000.76       | true                  | false                   | PayerBank        | BIC_HF02    | PID_HF      | 2201-12-01        |
      | VSAML-2146 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2501.0      | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.9 -    | Reversal     | Original              | D2A               | 2500.90      | 2500.90       | false                 | true                    | BeneficiaryBank  | BIC_REJ_01  | ENTITY03    | 2201-10-01        |
      | VSAML-2147 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2501.0      | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.9 -    | Reversal     | Original              | P2A               | 2500.90      | 2500.90       | true                  | true                    | PayerBank        | BIC_NM_02   | ENTITY_NM02 | 2025-07-20        |
      | VSAML-2148 | B2BCLM02 Contra Payment sent or received by Rejected Bank    | 2501.0      | Contra payment involving Bank (Sending/Receiving) is on Rejected Bank list 2500.9 -    | Amendment    | Original              | P2A               | 2500.90      | 2500.90       | true                  | true                    | PayerBank        | BIC_REJ_01  | ENTITY_NM02 | 2025-07-20        |
      | VSAML-2157 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2501.0      | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Original     | Original              | P2A               | 2500.90      | 2500.90       | false                 | false                   | UltimateDebtor   | BIC_NM_01   | PID_NM01    | 2025-09-01        |
      | VSAML-2159 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2501.0      | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Original     | Original              | P2A               | 2500.90      | 2500.90       | false                 | true                    | UltimateDebtor   | BIC_NM_01   | ENTITY90    | 2025-09-01        |
      | VSAML-2160 | B2BCLM03 Contra Payment sent or received by Rejected Company | 2501.0      | Contra payment involving Company (Sending/Receiving) is on Rejected Bank list 2500.9 - | Original     | Original              | P2A               | 2500.90      | 2500.90       | false                 | true                    | UltimateDebtor   | BIC_NM_01   | ENTITY_NM03 | 2201-09-01        |
      | VSAML-2166 | B2BCLM04 High Value Threshold breach                         | 19000000.0  | High Value Threshold Breach 19000000.0 -                                               | Amendment    | Original              | PayIn             | 19000000.00  | 19000000.00   | false                 | false                   | BeneficiaryBank  | BIC_HF09    | PID_HF02    | 2025-12-20        |
      | VSAML-2167 | B2BCLM04 High Value Threshold breach                         | 190000.0    | High Value Threshold Breach 190000.0 -                                                 | Amendment    | Original              | PayIn             | 190000.00    | 190000.00     | false                 | false                   | BeneficiaryBank  | HVTBIC01    | PID_HF02    | 2025-12-20        |
      | VSAML-2168 | B2BCLM04 High Value Threshold breach                         | 190000.0    | High Value Threshold Breach 190000.0 -                                                 | Amendment    | Original              | PayIn             | 190000.00    | 190000.00     | false                 | false                   | BeneficiaryBank  | HVTBIC00    | PID_HF020   | 2201-12-20        |
      | VSAML-2169 | B2BCLM04 High Value Threshold breach                         | 19000000.0  | High Value Threshold Breach 19000000.0 -                                               | Amendment    | Original              | PayIn             | 19000000.00  | 19000000.00   | false                 | false                   | BeneficiaryBank  | BIC_HF09    | PID_HF09    | 2100-12-20        |
      | VSAML-2170 | B2BCLM04 High Value Threshold breach                         | 300000000.0 | High Value Threshold Breach 300000000.0 -                                              | Reversal     | Reversal              | PayIn             | 300000000.00 | 300000000.00  | false                 | false                   | BeneficiaryBank  | BIC_HF03    | PID_HF02    | 2025-12-20        |
      | VSAML-2178 | B2BCLM05 Payment sent or received by Blocked Bank            | 1200000.0   | Either Sending or Receiving, or both, is a Blocked Bank 1200000.0 -                    | Original     | Original              | P2A               | 1200000.00   | 1200000.00    | false                 | false                   | PayerBank        | PBBIC900    | ENTITY01    | 2201-07-01        |
      | VSAML-2179 | B2BCLM05 Payment sent or received by Blocked Bank            | 2300000.0   | Either Sending or Receiving, or both, is a Blocked Bank 2300000.0 -                    | Amendment    | Original              | D2A               | 2300000.00   | 2300000.00    | false                 | false                   | PayerBank        | OBBIC_NM005 | ENTITY_NM02 | 2025-07-01        |
      | VSAML-2180 | B2BCLM05 Payment sent or received by Blocked Bank            | 2300000.0   | Either Sending or Receiving, or both, is a Blocked Bank 2300000.0 -                    | Reversal     | Original              | D2A               | 2300000.00   | 2300000.00    | false                 | false                   | PayerBank        | OBBIC_NM005 | ENTITY_NM02 | 2025-07-01        |
      | VSAML-2181 | B2BCLM05 Payment sent or received by Blocked Bank            | 2300000.0   | Either Sending or Receiving, or both, is a Blocked Bank 2300000.0 -                    | Amendment    | Original              | D2A               | 2300000.00   | 2300000.00    | false                 | false                   | UltimateDebtor   | OBBIC_NM005 | ENTITY_NM02 | 2025-07-01        |
      | VSAML-2184 | B2BCLM06 Payment sent or received by Blocked Company         | 2000000.0   | Either Sending or Receiving, or both, is a Blocked Client 2000000.0 -                  | Original     | Original              | P2A               | 2000000.00   | 2000000.00    | false                 | false                   | PayerBank        | BIC512      | ENTITY01    | 2201-07-01        |
      | VSAML-2185 | B2BCLM06 Payment sent or received by Blocked Company         | 1800000.0   | Either Sending or Receiving, or both, is a Blocked Client 1800000.0 -                  | Original     | Original              | D2A               | 1800000.00   | 1800000.00    | false                 | false                   | BeneficiaryBank  | BIC_NM000   | ENTITY_NM08 | 2025-07-01        |
      | VSAML-2186 | B2BCLM06 Payment sent or received by Blocked Company         | 1800000.0   | Either Sending or Receiving, or both, is a Blocked Client 1800000.0 -                  | Reversal     | Original              | D2A               | 1800000.00   | 1800000.00    | false                 | false                   | BeneficiaryBank  | BIC001      | ENTITY108   | 2025-07-01        |

  Scenario Outline: Validate Live monitoring Person to Person detection is working as Expected for Jira id "<jiraId>".
    Given I prepare request for live monitoring screening Person to Person detection:
      | fieldName               | expectedValue             |
      | uniqueTransactionType   | <uniqueTransactionType>   |
      | uniquePaymentType       | <uniquePaymentType>       |
      | uniqueBaseAmt           | <uniqueBaseAmt>           |
      | uniqueRescreeningFlag   | <uniqueRescreeningFlag>   |
      | uniqueContraPaymentFlag | <uniqueContraPaymentFlag> |
      | uniqueEntityType        | <uniqueEntityType>        |
      | uniqueId                | <uniqueId>                |
      | uniquePaymentDate       | <uniquePaymentDate>       |
      | uniqueEntitySubType     | <uniqueEntitySubType>     |

    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "LiveMonitoring" is "Approved" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page

    Examples:
      | jiraId     | scenarioName                      | score   | detectionDescription                     | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId     | uniquePaymentDate | uniqueEntitySubType |
      | VSAML-2189 | B2BCLM07 Person to person Payment | 20000.0 | Person to Person Payment (P2P) 20000.0 - | Original              | P2A               | 20000.00      | false                 | false                   | Payer            | ENTITY001    | 2025-08-01        | CORPORATE           |
      | VSAML-2190 | B2BCLM07 Person to person Payment | 50000.0 | Person to Person Payment (P2P) 50000.0 - | Original              | D2A               | 50000.00      | true                  | false                   | Payer            | CO_200099406 | 2025-08-02        | INDIVIDUAL          |
      | VSAML-2191 | B2BCLM07 Person to person Payment | 9800.0  | Person to Person Payment (P2P) 9800.0 -  | Original              | D2A               | 9800.00       | false                 | false                   | Beneficiary      | CO_200099406 | 2025-08-03        | INDIVIDUAL          |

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
    And I assert that status for alert type "LiveMonitoring" is "Approved" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page

    Examples:
      | jiraId     | scenarioName                  | score | detectionDescription                     | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueAddressCountry |
      | VSAML-2202 | B2BCLM08 Sanctioned Countries | 750   | B2BCLM08 Sanctioned Countries: 200000.99 | Original              | P2A               | 200000.99     | false                 | false                   | PayerBank        | ENTITY001 | 2022-12-31        | US                   |
      | VSAML-2201 | B2BCLM08 Sanctioned Countries | 750   | B2BCLM08 Sanctioned Countries: 200000.99 | Original              | P2A               | 200000.99     | false                 | false                   | PayerBank        | ENTITY001 | 2022-12-31        | US                   |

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
    And I assert that status for alert type "LiveMonitoring" is "Approved" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Fraud-Payment view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page

    Examples:
      | jiraId     | scenarioName                 | score   | detectionDescription                                                                             | uniqueTransactionType | uniquePaymentType | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueId  | uniquePaymentDate | uniqueprmyIndustryClsfnCd |
      | VSAML-2212 | B2BCLM09 Prohibited industry | 10001.0 | Primary industry classification code of the entity is on the prohibited_industry_list 10000.99 - | Original              | P2A               | 10000.99      | false                 | false                   | BeneficiaryBank  | ENTITY011 | 2025-08-01        | 111111                    |
      | VSAML-2213 | B2BCLM09 Prohibited industry | 10001.0 | Primary industry classification code of the entity is on the prohibited_industry_list 10000.99 - | Original              | P2A               | 10000.99      | false                 | false                   | BeneficiaryBank  | ENTITY011 | 2025-08-01        | 111111                    |