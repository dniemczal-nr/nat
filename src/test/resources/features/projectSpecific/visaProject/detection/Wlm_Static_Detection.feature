@Visa_WlmDetection @Visa_Regression @Visa_Smoke @Visa_Regression_Small
Feature: Validate static Detection for wlm.

  Scenario: Validate wlm b2bc wlm entity static detection is working as expected
    Given I open NetReveal Environment
    And I log into NetReveal as "ADMIN"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I assert that the title of the page contains: "Detection Check Manager"
    And I click on link with text: "EntityB2BC"
    And I assert that the detection check name contains "Detection Check - EntityB2BC"
    And I filter Status Column with "On" value
    And I assert that data source have following detection rules
      | Entity Country Name against CNTRY B2BC Internal List - Delta |
      | Entity Country Name against CNTRY B2BC Internal List - Full  |
      | Entity Country Name against Embargoed Countries              |
      | Entity Name against ENT B2BC Internal List - Delta           |
      | Entity Name against ENT B2BC Internal List - Full            |
      | Entity Name against ENT WC Adverse Media - Delta             |
      | Entity Name against ENT WC Adverse Media - Full              |
      | Entity Name against ENT WC PEP - Delta                       |
      | Entity Name against ENT WC PEP - Full                        |
      | Entity Name against ENT WC Sanctions - Delta                 |
      | Entity Name against ENT WC Sanctions - Full                  |
      | Entity Name against IND B2BC Internal List - Delta           |
      | Entity Name against IND B2BC Internal List - Full            |
      | Entity Name against IND WC Adverse Media - Delta             |
      | Entity Name against IND WC Adverse Media - Full              |
      | Entity Name against IND WC PEP - Delta                       |
      | Entity Name against IND WC PEP - Full                        |
      | Entity Name against IND WC Sanctions - Delta                 |
      | Entity Name against IND WC Sanctions - Full                  |
      | Entity Name and Country against ENT WC Adverse Media - Delta |
      | Entity Name and Country against ENT WC Adverse Media - Full  |
      | Entity Name and Country against ENT WC PEP - Delta           |
      | Entity Name and Country against ENT WC PEP - Full            |
      | Entity Name and Country against ENT WC Sanctions - Delta     |
      | Entity Name and Country against ENT WC Sanctions - Full      |
      | Entity Name and Country against IND WC Adverse Media - Delta |
      | Entity Name and Country against IND WC Adverse Media - Full  |
      | Entity Name and Country against IND WC PEP - Delta           |
      | Entity Name and Country against IND WC PEP - Full            |
      | Entity Name and Country against IND WC Sanctions - Delta     |
      | Entity Name and Country against IND WC Sanctions - Full      |
      | Entity against ENT B2BC Internal List - Delta                |
      | Entity against ENT B2BC Internal List - Full                 |
      | Entity against IND B2BC Internal List - Delta                |
      | Entity against IND B2BC Internal List - Full                 |
#    And I assert that for each detection rule check Detail,data source conditions is expected

  Scenario: Validate wlm b2bc wlm payment static detection is working as expected
    Given I open NetReveal Environment
    And I log into NetReveal as "ADMIN"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    Then I assert that the title of the page contains: "Detection Check Manager"
    And I click on link with text: "PaymentB2BC"
    And I assert that the detection check name contains "Detection Check - PaymentB2BC"
    And I filter Status Column with "On" value
    And I assert that data source have following detection rules
      |Payment additionalMessageInfo against B2BC Internal List|
      |Payment additionalMessageInfo against WC Adverse Media|
      |Payment additionalMessageInfo against WC PEP|
      |Payment additionalMessageInfo against WC Sanctions|
      |Payment contraPaymentNotes against B2BC Internal List|
      |Payment contraPaymentNotes against WC Adverse Media|
      |Payment contraPaymentNotes against WC PEP|
      |Payment contraPaymentNotes against WC Sanctions|
      |Payment creditorAgentInstruction against B2BC Internal List|
      |Payment creditorAgentInstruction against WC Adverse Media|
      |Payment creditorAgentInstruction against WC PEP|
      |Payment creditorAgentInstruction against WC Sanctions|
      |Payment fields against Embargoed Countries|
      |Payment messageInstructions against B2BC Internal List|
      |Payment messageInstructions against WC Adverse Media|
      |Payment messageInstructions against WC PEP|
      |Payment messageInstructions against WC Sanctions|
      |additionalMessageInfo against B2BC Internal List|
      |contraPaymentNotes against B2BC Internal List|
      |creditorAgentInstruction against B2BC Internal List|
      |messageInstruction against B2BC Internal List|
#    And I assert that for each detection rule check Detail,data source conditions for payment b2bc is expected

