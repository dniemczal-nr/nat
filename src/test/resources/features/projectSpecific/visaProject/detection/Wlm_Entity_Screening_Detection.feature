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
    And I assert that status for alert type "Entity" is "Alert" in response
    And I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_01"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value for WLM
    And I select the first available alert on All Alerts Page
    Then I assert field values in score details on Alert Details Page:
      | fieldName        | expectedValue  |
      | Individual Score | <Score>        |
      | Match Against    | <matchAgainst> |
      | Check Name       | <checkName>    |
      | Match Data       | <matchData>    |
      | Match Reason     | <matchReason>  |
    And I verify all soft asserts

    @Visa_Smoke
    Examples:
      | jiraId     | inputName       | inputCountry | inputNationality | inputIdNumber | Score | matchAgainst   | checkName                              | matchData                                                                                                                                                 | matchReason |
      | VSAML-2462 | JAVEDAN MEHR TO | ZZ           | ZZ               | 10000000000   | 90%   | B2BC SANCTIONS | Entity against ENT WC Sanctions - Full | subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% JAVEDAN MEHR TOOS subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% Javedan Mehr Toos | Sanction    |

    Examples:
      | jiraId     | inputName         | inputCountry | inputNationality | inputIdNumber | Score | matchAgainst   | checkName                              | matchData                                                              | matchReason |
      | VSAML-2466 | Liberty Transport Enterprises | ZZ           | ZZ               | 10000000000   | 90%   | B2BC Internal List | Entity against ENT B2BC Internal List - Full | subject_name = Liberty Transport Enterprises Fuzzy Match >= 85% Liberty Transport Enterprises LTE                                                         | Sanction    |
      | VSAML-2463 | Yayale AHMED                  | ZZ           | US               | 10000000000   | 100%  | WORLDCHECK         | Entity against IND WC PEP - Full             | subject_name = Yayale AHMED Weighted Fuzzy Match >= 90% Yayale AHMED                                                                                      | PEP         |
      | VSAML-2464 | MXXXXXX XXXXXXXXX             | ZZ           | ZZ               | 10100686779   | 100%  | B2BC SANCTIONS     | Entity against ENT WC Sanctions - Full       | subject_idnumber = 10100686779 Weighted Fuzzy Match >= 95% 10100686779                                                                                    | Sanction    |
      | VSAML-2467 | John A. Doe J.D.              | ZZ           | ZZ               | 10000000000   | 100%  | B2BC Internal List | Entity against IND B2BC Internal List - Full | subject_name = John A. Doe J.D. Fuzzy Match >= 85% John A. Doe J.D.                                                                                       | Sanction    |
