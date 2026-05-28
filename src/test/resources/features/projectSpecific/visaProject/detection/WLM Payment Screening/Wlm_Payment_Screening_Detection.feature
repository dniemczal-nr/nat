#mvn clean verify -Dcucumber.filter.tags=@visaWlmPaymentScreeningDetection -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true "-Dmaven.surefire.debug=-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.xcompiler=NONE" -Dapplication.environment=visa_azureqa3

@visaWlmPaymentScreeningDetection @Visa_Regression @Visa_Detections @Visa_Regression_Small
Feature: Validate Detection for WLM B2BC Payment Screening - Positive (alert created)

  Scenario Outline: CheckName: ["<checkName>"] for field "<fieldName>" with value "<valueName>" is working as expected for "<jiraId>"
    Given I prepare request for wlm payment screening detection for field "<fieldName>" with value "<valueName>"
    When I send post request to caas API endpoint
    Then I validate status code is "200"
    And I assert that status for alert type "Payment" is "Alert" in response
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_02"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/02/2026            |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value for WLM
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

    @Visa_Smoke
    Examples:
      | jiraId     | fieldName             | valueName                     | uid     | score | matchAgainst   | checkName                                          | matchData                                                                                                                                                                                                                                       | matchExclusions | matchReason |
      | VSAML-2377 | additionalMessageInfo | ISLAMIC AZAD UNIVERSITY (IAU) | 1334649 | 100%  | B2BC SANCTIONS | Payment additionalMessageInfo against WC Sanctions | additionalmessageinfo = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% ISLAMIC AZAD UNIVERSITY (IAU) additionalmessageinfo = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% Islamic Azad University (IAU) | N               | Sanction    |


    Examples:
      | jiraId     | fieldName             | valueName                                                                       | uid     | score | matchAgainst   | checkName                                          | matchData                                                                                                                                                                                                                                   | matchExclusions | matchReason |
      | VSAML-2378 | additionalMessageInfo | 10100686779                                                                     | 1345121 | 100%  | B2BC SANCTIONS | Payment additionalMessageInfo against WC Sanctions | additionalmessageinfo = 10100686779 Exact Free Text Match 10100686779                                                                                                                                                                       | N               | Sanction    |
      | VSAML-2379 | additionalMessageInfo | 521-77-7121                                                                     | 162276  | 100%  | B2BC SANCTIONS | Payment additionalMessageInfo against WC Sanctions | additionalmessageinfo = 521-77-7121 Exact Free Text Match 521-77-7121                                                                                                                                                                       | N               | Sanction    |
      | VSAML-2380 | additionalMessageInfo | PU224040                                                                        | 8075866 | 100%  | B2BC SANCTIONS | Payment additionalMessageInfo against WC Sanctions | additionalmessageinfo = PU224040 Exact Free Text Match PU224040                                                                                                                                                                             | N               | Sanction    |
      | VSAML-2381 | additionalMessageInfo | Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah | 2794863 | 100%  | B2BC SANCTIONS | Payment additionalMessageInfo against WC Sanctions | additionalmessageinfo = Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah Concatenated Free Text Match >= 95% Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah                 | N               | Sanction    |
      | VSAML-2365 | messageInstructions   | ISLAMIC AZAD UNIVERSITY (IAU)                                                   | 1334649 | 100%  | B2BC SANCTIONS | Payment messageInstructions against WC Sanctions   | messageinstructions = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% ISLAMIC AZAD UNIVERSITY (IAU) messageinstructions = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% Islamic Azad University (IAU) | N               | Sanction    |
      | VSAML-2366 | messageInstructions   | 10100686779                                                                     | 1345121 | 100%  | B2BC SANCTIONS | Payment messageInstructions against WC Sanctions   | messageinstructions = 10100686779 Exact Free Text Match 10100686779                                                                                                                                                                         | N               | Sanction    |
      | VSAML-2368 | messageInstructions   | PU224040                                                                        | 8075866 | 100%  | B2BC SANCTIONS | Payment messageInstructions against WC Sanctions   | messageinstructions = PU224040 Exact Free Text Match PU224040                                                                                                                                                                               | N               | Sanction    |
      | VSAML-2367 | messageInstructions   | 521-77-7121                                                                     | 162276  | 100%  | B2BC SANCTIONS | Payment messageInstructions against WC Sanctions   | messageinstructions = 521-77-7121 Exact Free Text Match 521-77-7121                                                                                                                                                                         | N               | Sanction    |
      | VSAML-2369 | messageInstructions   | Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah | 2794863 | 100%  | B2BC SANCTIONS | Payment messageInstructions against WC Sanctions   | messageinstructions = Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah Concatenated Free Text Match >= 95% Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah                   | N               | Sanction    |
      | VSAML-2394 | contraPaymentNotes    | ISLAMIC AZAD UNIVERSITY (IAU)                                                   | 1334649 | 100%  | B2BC SANCTIONS | Payment contraPaymentNotes against WC Sanctions    | contrapaymentnotes = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% ISLAMIC AZAD UNIVERSITY (IAU) contrapaymentnotes = ISLAMIC AZAD UNIVERSITY (IAU) Concatenated Free Text Match >= 90% Islamic Azad University (IAU)   | N               | Sanction    |
      | VSAML-2395 | contraPaymentNotes    | 10100686779                                                                     | 1345121 | 100%  | B2BC SANCTIONS | Payment contraPaymentNotes against WC Sanctions    | contrapaymentnotes = 10100686779 Exact Free Text Match 10100686779                                                                                                                                                                          | N               | Sanction    |
      | VSAML-2396 | contraPaymentNotes    | PU224040                                                                        | 8075866 | 100%  | B2BC SANCTIONS | Payment contraPaymentNotes against WC Sanctions    | contrapaymentnotes = PU224040 Exact Free Text Match PU224040                                                                                                                                                                                | N               | Sanction    |
      | VSAML-2397 | contraPaymentNotes    | 521-77-7121                                                                     | 162276  | 100%  | B2BC SANCTIONS | Payment contraPaymentNotes against WC Sanctions    | contrapaymentnotes = 521-77-7121 Exact Free Text Match 521-77-7121                                                                                                                                                                          | N               | Sanction    |
      | VSAML-2398 | contraPaymentNotes    | Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah | 2794863 | 100%  | B2BC SANCTIONS | Payment contraPaymentNotes against WC Sanctions    | contrapaymentnotes = Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah Concatenated Free Text Match >= 95% Pr. Amir Sultan Street, Khalidiya Business Center, 3rd Floor, Khalidiya, Jeddah                    | N               | Sanction    |
