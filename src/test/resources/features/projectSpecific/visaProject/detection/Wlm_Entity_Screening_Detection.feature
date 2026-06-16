@Visa_WlmEntityScreeningDetection @Visa_Regression @Visa_Regression_Small
Feature: Validate Detection for WLM B2BC Entity Screening Tests

  Scenario Outline: Validate WLM Entity screening detection for check name "<checkName>" and fields "<inputName>", "<inputNationality>", "<inputCountry>" and "<inputIdNumber>" is working as expected for valid "<matchData>" for "<jiraId>"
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
    And I log into NetReveal as "test_b2bc_sa_01"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Source        | Real Time       |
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

    @Visa_Smoke
    Examples:
      | jiraId     | inputName        | inputCountry | inputNationality | inputIdNumber | inputEntityType | Score | matchAgainst   | checkName                                               | matchData                                                                                                                                                                                                                                                                                                        | matchReason |
      | VSAML-2462 | JAVEDAN MEHR TOO | ZZ           | ZZ               | 1000000000    | UltimateDebtor  | 93%   | B2BC SANCTIONS | Entity Name and Country against ENT WC Sanctions - Full | subject_name = JAVEDAN MEHR TOO Concatenated Free Text Match >= 90% JAVEDAN MEHR TOOS subject_name = JAVEDAN MEHR TOO Concatenated Free Text Match >= 90% Javedan Mehr Toos                                                                                                                                      | Sanction    |
      | VSAML-2479 | Omar HAMMAMI     | ZZ           | ZZ               | 10000000000   | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against IND WC Sanctions - Full | subject_name = Omar HAMMAMI Concatenated Free Text Match >= 90% HAMMAMI OMAR subject_name = Omar HAMMAMI Concatenated Free Text Match >= 90% OMAR HAMMAMI subject_name = Omar HAMMAMI Concatenated Free Text Match >= 90% Omar HAMMAMI subject_name = Omar HAMMAMI Concatenated Free Text Match >= 90% Omar Hamm | Sanction    |

    Examples:
      | jiraId     | inputName                           | inputCountry | inputNationality | inputIdNumber | inputEntityType | Score | matchAgainst   | checkName                                               | matchData                                                                                                                                                                                                                                                                                                       | matchReason |
      | VSAML-2463 | MXXXXXX XXXXXXXXX                   | ZZ           | ZZ               | 10100686779   | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against ENT WC Sanctions - Full | subject_idnumber = 10100686779 Free Text Match >= 95% 10100686779                                                                                                                                                                                                                                               | Sanction    |
      | VSAML-2464 | XXXXXXX XXXXXX                      | RU           | XX               | 1038035       | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Country Name against Embargoed Countries         | subject_country = Russia Fuzzy Match >= 95% RUSSIA subject_country = Russia Fuzzy Match >= 95% RUSSIAN FEDERATION                                                                                                                                                                                               | Sanction    |
      | VSAML-2468 | NATIONAL INVESTMENT COMPANY OF IRAN | IR           | ZZ               | INU0085       | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against ENT WC Sanctions - Full | subject_idnumber = INU0085 Free Text Match >= 95% INU0085                                                                                                                                                                                                                                                       | Sanction    |
      | VSAML-2481 | XXXXXXX XXXXXXXXX                   | XX           | US               | 16616334538   | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against IND WC Sanctions - Full | subject_idnumber = 16616334538 Free Text Match >= 95% 16616334538                                                                                                                                                                                                                                               | Sanction    |
      | VSAML-2483 | Viktor Andriyovych EMELIANENKO      | GB           | GB               | 100000000000  | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against IND WC Sanctions - Full | subject_name = Viktor Andriyovych EMELIANENKO Concatenated Free Text Match >= 90% Viktor Andriyovych EMELIANENKO subject_name = Viktor Andriyovych EMELIANENKO Concatenated Free Text Match >= 90% Viktor Andriyovych EMELYANENKO subject_name = Viktor Andriyovych EMELIANENKO Concatenated Free Text Match >= | Sanction    |
#      | VSAML-2461 | JAVEDAN MEHR TOO                    | IR           | ZZ               | 10000000000   | UltimateDebtor  | 93%   | B2BC SANCTIONS | Entity Name and Country against ENT WC Sanctions - Full |                                                                                                                                                                                                                                                                                                                  | Sanction    |
#      | VSAML-2480 | Omar HAMMAMI                        | US           | US               | 10000000000   | UltimateDebtor  | 100%  | B2BC SANCTIONS | Entity Name and Country against IND WC Sanctions - Full |                                                                                                                                                                                                                                                                                                                  | Sanction    |
#      | VSAML-2482 | RUSSIA                              | RU           | TR               | 1038035       | UltimateDebtor  | 100%  | WORLDCHECK     | Entity against IND WC Sanctions - Full                  | subject_country = Russia Exact Match RUSSIA subject_country = Russia Exact Match RUSSIAN FEDERATION                                                                                                                                                                                                              | Sanction    |
