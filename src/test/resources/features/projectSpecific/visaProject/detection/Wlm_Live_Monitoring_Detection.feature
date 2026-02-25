#mvn clean verify -Dcucumber.filter.tags=@wlmPaymentScreening -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@Live_Monitoring_Detection @Visa_Regression
Feature: Validate live monitoring detection test

@Visa_Smoke
Scenario Outline: Validate Live monitoring detection is working as Expected for Jira id "<jiraId>".
  Given I prepare request for live monitoring screening detection:
    | fieldName               | expectedValue         |
    | uniqueAction            | <uniqueAction>        |
    | uniqueTransactionType   | <uniqueTransactionType>|
    | uniquePaymentType       | <uniquePaymentType>   |
    | uniqueAmount            | <uniqueAmount>        |
    | uniqueBaseAmt           | <uniqueBaseAmt>       |
    | uniqueRescreeningFlag   | <uniqueRescreeningFlag>|
    | uniqueContraPaymentFlag | <uniqueContraPaymentFlag>|
    | uniqueEntityType        | <uniqueEntityType>    |
    | uniqueBic               | <uniqueBic>           |
    | uniqueId                | <uniqueId>            |
    | uniquePaymentDate       | <uniquePaymentDate>   |
  When I send post request to caas API endpoint
  Then I validate status code is "200"
  And I assert that status for alert type "LiveMonitoring" is "REJECTED" in response
  Given I open NetReveal Environment
  And I log into NetReveal as "admin"
  When I am on Main Menu
  And I open menu item: "Group Work->All Alerts"
  And I am providing and submitting a search criteria in on All Alerts with view type "Fraud - Payment"
    | field     | value      |
    | Date From | 01/02/2026 |
  And I filter results by "Payment ID" column with "" value
  Then I assert that description for a alert is coming as expected "<detectionDescription>"
  When I select the first available alert on My Alerts Page
  Then I assert detection details for live monitoring on Alert Details Page:
    | fieldName             | expectedValue          |
    | Scenario Name         | <scenarioName>         |
    | Score                 | <score>                |
    | Detection Description | <detectionDescription> |

  Examples:
        | jiraId     | scenarioName             | score  | detectionDescription                                               | uniqueAction | uniqueTransactionType | uniquePaymentType | uniqueAmount | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueBic | uniqueId  | uniquePaymentDate |
        | VSAML-2129 | B2BCLM01 High Focus List | 4301.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 - | Original     | Original              | P2A               | 4300.76      | 4300.76       | false                 | false                   | PayerBank        | BIC_HF01  | PID_HF01  | 2025-12-01        |
        | VSAML-2130 | B2BCLM01 High Focus List | 1001.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 1000.76 - | Amendment    | Original              | P2A               | 1000.76      | 1000.76       | true                  | false                   | OriginatorBank   | BIC_HF02  | PID_HF    | 2022-12-01        |
        | VSAML-2131 | B2BCLM01 High Focus List | 5001.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 5000.96 - | Original     | Original              | P2A               | 5000.96      | 5000.76       | false                 | false                   | BeneficiaryBank  | BIC_HF03  | PID_HF02  | 2027-12-01        |
        | VSAML-2132 | B2BCLM01 High Focus List | 2001.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 2000.90 - | Original     | Original              | P2A               | 2000.90      | 2000.90       | false                 | true                    | Payer            | BIC_HF03  | WAOPID123 | 2030-01-20        |
        | VSAML-2133 | B2BCLM01 High Focus List | 4301.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 - | Original     | Original              | P2A               | 4300.76      | 4300.76       | true                  | true                    | Originator       | PBBIC144  | WAOPID01  | 2025-12-20        |
        | VSAML-2134 | B2BCLM01 High Focus List | 4301.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 - | Original     | Original              | P2A               | 4300.76      | 4300.76       | true                  | true                    | Beneficiary      | PBBIC211  | Payer     | 2025-12-20        |
        | VSAML-2135 | B2BCLM01 High Focus List | 2200.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 2200.10 - | Original     | Original              | P2A               | 2200.10      | 2200.10       | false                 | false                   | Collections      | PBBIC300  | Payer     | 2025-12-20        |
        | VSAML-2136 | B2BCLM01 High Focus List | 2500.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 2500.10 - | Original     | Original              | P2A               | 2500.10      | 2500.10       | false                 | false                   | CorporateOBO     | PBBIC400  | Payer     | 2022-12-31        |
        | VSAML-2137 | B2BCLM01 High Focus List | 2301.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 2300.90 - | Original     | Original              | P2A               | 2300.90      | 2300.90       | false                 | true                    | UltimateDebtor   | PBBIC455  | Payer     | 2022-12-31        |
        | VSAML-2138 | B2BCLM01 High Focus List | 4301.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.76 - | Original     | Original              | P2A               | 4300.76      | 4300.76       | true                  | false                   | WalletOperator   | PBBIC457  | Payer     | 2025-12-20        |
