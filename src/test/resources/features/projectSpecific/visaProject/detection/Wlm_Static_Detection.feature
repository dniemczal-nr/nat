@Visa_WlmEntityScreeningDetection @Visa_Regression @Visa_Smoke
Feature: Validate static Detection for wlm.

  Scenario: Validate wlm b2bc wlm entity static detection is working as expected
    Given I open NetReveal Environment
    And I log into NetReveal as "ADMIN"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I assert that the title of the page contains: "Detection Check Manager"
    And I click on link with text: "EntityB2BC"
    And I assert that the detection check name contains "Detection Check - EntityB2BC"
    And I assert that data source have following detection rules
      | Corporate Entity against ENT WC Adverse Media - Delta |
      | Corporate Entity against ENT WC Adverse Media - Full  |
      | Corporate Entity against ENT WC PEP - Delta           |
      | Corporate Entity against ENT WC PEP - Full            |
      | Entity against ENT B2BC Internal List - Delta         |
      | Entity against ENT B2BC Internal List - Full          |
      | Entity against ENT WC Sanctions - Delta               |
      | Entity against ENT WC Sanctions - Full                |
      | Entity against IND B2BC Internal List - Delta         |
      | Entity against IND B2BC Internal List - Full          |
      | Entity against IND WC Adverse Media - Delta           |
      | Entity against IND WC Adverse Media - Full            |
      | Entity against IND WC PEP - Delta                     |
      | Entity against IND WC PEP - Full                      |
      | Entity against IND WC Sanctions - Delta               |
      | Entity against IND WC Sanctions - Full                |
    And I assert that for each detection rule check Detail,data source conditions is expected
    And I verify all soft asserts

  Scenario: Validate wlm b2bc wlm payment static detection is working as expected
    Given I open NetReveal Environment
    And I log into NetReveal as "ADMIN"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I assert that the title of the page contains: "Detection Check Manager"
    And I click on link with text: "PaymentB2BC"
    And I assert that the detection check name contains "Detection Check - PaymentB2BC"
    And I assert that data source have following detection rules
      | Payment fields against Sanctioned Countries         |
      | additionalMessageInfo against B2BC Internal List    |
      | additionalMessageInfo against WC Adverse Media      |
      | additionalMessageInfo against WC PEP                |
      | additionalMessageInfo against WC Sanctions          |
      | contraPaymentNotes against B2BC Internal List       |
      | contraPaymentNotes against WC Adverse Media         |
      | contraPaymentNotes against WC PEP                   |
      | contraPaymentNotes against WC Sanctions             |
      | creditorAgentInstruction against B2BC Internal List |
      | creditorAgentInstruction against WC Adverse Media   |
      | creditorAgentInstruction against WC PEP             |
      | creditorAgentInstruction against WC Sanctions       |
      | messageInstruction against B2BC Internal List       |
      | messageInstruction against WC Adverse Media         |
      | messageInstruction against WC PEP                   |
      | messageInstruction against WC Sanctions             |

    And I assert that for each detection rule check Detail,data source conditions for payment b2bc is expected
    And I verify all soft asserts


