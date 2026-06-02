#mvn clean verify -Dcucumber.filter.tags=@visaWlmPaymentScreeningDetection -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@visaWlmPaymentScreeningDetection @Visa_Regression @Visa_Detections @Negative_Scenario @Visa_Regression_Small
Feature: Validate Detection for WLM B2BC Payment Screening - Negative (alert not created)

  Scenario Outline: Validate wlm payment screening detection for field "<fieldName>" for negative scenarios with value "<valueName>" is working as expected for "<jiraId>"
    Given I prepare request for wlm payment screening detection for field "<fieldName>" with value "<valueName>"
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "Payment" is "Approved" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/02/2026            |
      | Type/Sub-Type | Transaction Filtering |
    And I filter results by "Payment ID" column with "" value
    Then I assert no alert should be displayed on the alert search page

    Examples:
      | jiraId     | fieldName             | valueName                                         |
      | VSAML-2370 | messageInstructions   | ISLAMIC AZAD UNIVER                               |
      | VSAML-2371 | messageInstructions   | 1010068677                                        |
      | VSAML-2372 | messageInstructions   | PU22404                                           |
      | VSAML-2373 | messageInstructions   | 123456789                                        |
      | VSAML-2374 | messageInstructions   | Pr. Amit Sultan Street, Khalidiya Business Center |
      | VSAML-2376 | messageInstructions   | Payment for flowers                               |
      | VSAML-2382 | additionalMessageInfo | ISLAMIC AZAD UNIVER                               |
      | VSAML-2383 | additionalMessageInfo | 1010068677                                        |
      | VSAML-2384 | additionalMessageInfo | PU22404                                           |
      | VSAML-2385 | additionalMessageInfo | 123456789                                        |
      | VSAML-2386 | additionalMessageInfo | Pr. Amit Sultan Street, Khalidiya Business Center |
      | VSAML-2388 | additionalMessageInfo | Payment for flowers                               |
      | VSAML-2394 | contraPaymentNotes    | ISLAMIC AZAD UNIVER                               |
      | VSAML-2395 | contraPaymentNotes    | 1010068677                                        |
      | VSAML-2396 | contraPaymentNotes    | PU22404                                           |
      | VSAML-2397 | contraPaymentNotes    | 123456789                                        |
      | VSAML-2398 | contraPaymentNotes    | Pr. Amit Sultan Street, Khalidiya Business Center |
      | VSAML-2400 | contraPaymentNotes    | Payment for flowers                               |