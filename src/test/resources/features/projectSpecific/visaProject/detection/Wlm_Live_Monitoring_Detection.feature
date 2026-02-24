#mvn clean verify -Dcucumber.filter.tags=@wlmPaymentScreening -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@Live_Monitoring_Detection @Visa_Regression
Feature: Validate live monitoring detection test
@122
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
    | jiraId     | scenarioName             | score  | detectionDescription                                              | uniqueAction | uniqueTransactionType | uniquePaymentType | uniqueAmount | uniqueBaseAmt | uniqueRescreeningFlag | uniqueContraPaymentFlag | uniqueEntityType | uniqueBic | uniqueId | uniquePaymentDate |
    | VSAML-2377 | B2BCLM01 High Focus List | 4300.0 | Entity(Sending/Receiving) is a High Focus Bank or Entity 4300.0 - | Original     | Original             | P2A               | 4300         | 4300          | false                 | false                  | PayerBank        | BIC_HF01   | PID_HF01 | 2025-12-01        |
