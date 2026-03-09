#mvn clean verify -Dcucumber.filter.tags=@wlmPaymentScreening -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@Visa_WlmEntityScreeningDetection @Visa_Regression
Feature: Validate Detection for wlm Entity screening

  Scenario Outline: Validate wlm Entity screening detection for fields "<inputName>", "<inputNationality>", "<inputCountry>" and "<inputIdNumber>" is working as expected for valid "<matchData>" for "<jiraId>"
    Given I prepare request for entity screening detection:
      | fieldName        | expectedValue      |
      | inputName        | <inputName>        |
      | inputCountry     | <inputCountry>     |
      | inputNationality | <inputNationality> |
      | inputIdNumber    | <inputIdNumber>    |
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    Then I assert field values in Alert Details Page:
      | fieldName          | expectedValue     |
      | Score              | <score>           |
      | Match Against      | <matchAgainst>    |
      | Check Name         | <checkName>       |
      | Match Data         | <matchData>       |
      | Match Exclusions   | <matchExclusions> |
      | Match Reason       | <matchReason>     |
      | Watchlist Entry ID | <uid>             |
    And I verify all soft asserts

    Examples:
      | jiraId     | inputName           | inputCountry | inputNationality | inputIdNumber | uid     | score | matchAgainst   | checkName                              | matchData     | matchExclusions | matchReason |
      | VSAML-2461 | Shahabuddin DELAWAR | RU           | AF               | 10103036829   | 38443   | 100%  | B2BC SANCTIONS | Entity against ENT WC Sanctions - Full | Name Match    | N               | Sanctions   |
      | VSAML-2462 | JAVEDAN MEHR TOOS   | IR           | IR               | INU0085       | 1273759 | 100%  | B2BC SANCTIONS | Entity against ENT WC Sanctions - Full | Country Match | N               | Sanctions   |