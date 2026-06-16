#mvn clean verify -Dcucumber.filter.tags=@LiveMonitoringDetectionNegative -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@Visa_Regression @Visa_WlmEntityScreeningDetection @Negative_Scenario @Visa_Regression_Small
Feature: Validate alert is not creating for B2BC Entity Screening Tests detection test scenario

  Scenario Outline: Validate wlm Entity screening detection for fields "<inputName>", "<inputNationality>", "<inputCountry>" and "<inputIdNumber>" is working as expected for valid "<matchData>" for "<jiraId>"
    Given I prepare request for entity screening detection:
      | fieldName        | expectedValue      |
      | inputName        | <inputName>        |
      | inputCountry     | <inputCountry>     |
      | inputNationality | <inputNationality> |
      | inputIdNumber    | <inputIdNumber>    |
      | inputEntityType  | UltimateDebtor     |
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    Given I open NetReveal Environment
    When I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Source        | Real Time       |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page
    Examples:
      | jiraId     | inputName                | inputCountry | inputNationality | inputIdNumber |
      | VSAML-2466 | JAV                      | US           | ZZ               | 212646        |
      | VSAML-2467 | Am                       | US           | ZZ               | 212646        |
      | VSAML-2469 | JAVEDA                   | UL           | RR               | 101           |
      | VSAML-2475 | Cesar K                  | US           | ZZ               | 10000000000   |
      | VSAML-2476 | XXX                      | ZZ           | ZZ               | 1345121       |
      | VSAML-2477 | 13451                    | US           | ZZ               | 13451         |
      | VSAML-2477 | Anthony CE               | US           | ZZ               | 10000000000   |
      | VSAML-2484 | Deneez SooRGUT           | TR           | TR               | 548-91-5411   |
      | VSAML-2485 | XXX                      | US           | ZZ               | 212646        |
      | VSAML-2486 | XXX                      | UU           | ZZ               | 121212        |
      | VSAML-2487 | VEEktor Aych EMELIANENKO | GB           | GB               | 100000000000  |