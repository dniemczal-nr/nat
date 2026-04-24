@Visa_WlmEntityScreeningDetection @Visa_Regression
Feature: Validate Detection for wlm Entity screening

  Scenario Outline: Validate wlm Entity screening detection for fields "<inputName>", "<inputNationality>", "<inputCountry>" and "<inputIdNumber>" is working as expected for valid "<matchData>" for "<jiraId>"
    Given I prepare request for entity screening detection:
      | fieldName        | expectedValue      |
      | inputName        | <inputName>        |
      | inputCountry     | <inputCountry>     |
      | inputNationality | <inputNationality> |
      | inputIdNumber    | <inputIdNumber>    |
      | inputEntityType  | <inputEntityType>  |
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
    Then I assert field values in score detail table on Alert Details Page:
      | fieldName        | expectedValue  |
      | Individual Score | <Score>        |
      | Match Against    | <matchAgainst> |
      | Check Name       | <checkName>    |
      | Match Data       | <matchData>    |
      | Match Reason     | <matchReason>  |
    And I verify all soft asserts

    @Visa_Smoke
    Examples:
      | jiraId     | inputName       | inputCountry | inputNationality | inputIdNumber | inputEntityType | Score | matchAgainst   | checkName                              | matchData                                                                                                                                                 | matchReason |
      | VSAML-2462 | JAVEDAN MEHR TO | ZZ           | ZZ               | 10000000000   | UltimateDebtor  | 90%   | B2BC SANCTIONS | Entity against ENT WC Sanctions - Full | subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% JAVEDAN MEHR TOOS subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% Javedan Mehr Toos | Sanction    |

    Examples:
      | jiraId     | inputName                           | inputCountry | inputNationality | inputIdNumber | inputEntityType | Score | matchAgainst       | checkName                                  | matchData                                                                                                                                                                                                                                                                                                          | matchReason   |
      | VSAML-2461 | JAVEDAN MEHR TO                     | IR           | ZZ               | 10000000000   | UltimateDebtor  | 95%   | B2BC SANCTIONS     | Entity against ENT WC Sanctions - Full     | subject_country = Iran Exact Match IRAN subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% JAVEDAN MEHR TOOS subject_name = JAVEDAN MEHR TO Weighted Fuzzy Match >= 90% Javedan Mehr Toos                                                                                                                  | Sanction      |
      | VSAML-2463 | MXXXXXX XXXXXXXXX                   | ZZ           | ZZ               | 10100686779   | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against ENT WC Sanctions - Full     | subject_idnumber = 10100686779 Weighted Fuzzy Match >= 95% 10100686779                                                                                                                                                                                                                                             | Sanction      |
      | VSAML-2464 | XXXXXXX XXXXXX                      | RU           | XX               | 1038035       | UltimateDebtor  | 100%  | WORLDCHECK         | Entity against ENT WC Sanctions - Full     | subject_country = Russia Exact Match RUSSIA subject_country = Russia Exact Match RUSSIAN FEDERATION                                                                                                                                                                                                                | Sanction      |
      | VSAML-2468 | NATIONAL INVESTMENT COMPANY OF IRAN | IR           | ZZ               | INU0085       | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against ENT WC Sanctions - Full     | subject_idnumber = INU0085 Weighted Fuzzy Match >= 95% INU0085                                                                                                                                                                                                                                                     | Sanction      |
      | VSAML-2479 | Deniz SURGUT                        | TR           | ZZ               | 10000000000   | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against IND WC Sanctions - Full     | subject_name = Deniz SURGUT Weighted Fuzzy Match >= 90% Deniz SURGUT subject_name = Deniz SURGUT Weighted Fuzzy Match >= 90% Deniz SURGUT                                                                                                                                                                          | Sanction      |
      | VSAML-2480 | Omar HAMMAMI                        | US           | US               | 10000000000   | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against IND WC Sanctions - Full     | subject_country = United States Exact Match USA subject_name = Omar HAMMAMI Weighted Fuzzy Match >= 90% HAMMAMI OMAR subject_name = Omar HAMMAMI Weighted Fuzzy Match >= 90% OMAR HAMMAMI subject_name = Omar HAMMAMI Weighted Fuzzy Match >= 90% Omar HAMMAMI subject_name = Omar HAMMAMI Weighted Fuzzy Match >  | Sanction      |
      | VSAML-2481 | XXXXXXX XXXXXXXXX                   | XX           | US               | 16616334538   | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against IND WC Sanctions - Full     | subject_idnumber = 16616334538 Weighted Fuzzy Match >= 95% 16616334538                                                                                                                                                                                                                                             | Sanction      |
      | VSAML-2482 | RUSSIA                              | RU           | TR               | 1038035       | UltimateDebtor  | 100%  | WORLDCHECK         | Entity against IND WC Sanctions - Full     | subject_country = Russia Exact Match RUSSIA subject_country = Russia Exact Match RUSSIAN FEDERATION                                                                                                                                                                                                                | Sanction      |
      | VSAML-2483 | Viktor Andriyovych EMELIANENKO      | GB           | GB               | 100000000000  | UltimateDebtor  | 100%  | B2BC SANCTIONS     | Entity against IND WC Sanctions - Full     | subject_name = Viktor Andriyovych EMELIANENKO Weighted Fuzzy Match >= 90% Victor Andreevich EMELIANENKO subject_name = Viktor Andriyovych EMELIANENKO Weighted Fuzzy Match >= 90% Victor Andreevich Emelianenko subject_name = Viktor Andriyovych EMELIANENKO Weighted Fuzzy Match >= 90% Viktor Andreevich EME    | Sanction      |

  Scenario Outline: Validate alert generation 2 times for wlm Entity screening detection with fields "<inputName>", "<inputNationality>", "<inputCountry>", "<inputIdNumber>" and ""<inputEntityType>" is working as expected for "<jiraId>"
    Given I prepare request for entity screening detection in bulk:
      | fieldName        | expectedValue      |
      | inputName        | <inputName>        |
      | inputCountry     | <inputCountry>     |
      | inputNationality | <inputNationality> |
      | inputIdNumber    | <inputIdNumber>    |
      | inputEntityType  | <inputEntityType>  |

    Examples:
      | jiraId     | inputName               | inputCountry | inputNationality | inputIdNumber | inputEntityType |
      | VSAML-2512 | Guillermo CARDOSO-ARIAS | US           | US               | 0000          | UltimateDebtor  |
      | VSAML-2513 | Guillermo CARDOSO-ARIAS | US           | US               | 0000          | Beneficiary     |

  Scenario Outline: Validate wlm Entity screening detection for Batch source with fields "<inputName>", "<inputNationality>", "<inputCountry>", "<inputIdNumber>" and ""<inputEntityType>" is working as expected for valid "<matchData>" for "<jiraId>"
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_01"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value from file for WLM
    And I filter results by "Check Reason" column with "<matchReason>" value
    And I select the first available alert on All Alerts Page
    Then I assert field values in score detail table on Alert Details Page:
      | fieldName        | expectedValue  |
      | Individual Score | <Score>        |
      | Match Against    | <matchAgainst> |
      | Check Name       | <checkName>    |
      | Match Data       | <matchData>    |
      | Match Reason     | <matchReason>  |
    And I verify all soft asserts

    Examples:
      | Score | matchAgainst       | checkName                                  | matchData                                                                                                                                                                             | matchReason   |
      | 100%  | B2BC ADVERSE MEDIA | Entity against IND WC Adverse Media - Full | subject_name = Guillermo CARDOSO-ARIAS Weighted Fuzzy Match >= 90% Guillermo CARDOSO-ARIAS subject_name = Guillermo CARDOSO-ARIAS Weighted Fuzzy Match >= 90% Guillermo CARDOSO-ARIAS | Adverse Media |
      | 100%  | B2BC ADVERSE MEDIA | Entity against IND WC Adverse Media - Full | subject_name = Guillermo CARDOSO-ARIAS Weighted Fuzzy Match >= 90% Guillermo CARDOSO-ARIAS subject_name = Guillermo CARDOSO-ARIAS Weighted Fuzzy Match >= 90% Guillermo CARDOSO-ARIAS | Adverse Media |