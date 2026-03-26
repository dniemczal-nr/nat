@IspCDDBatchRegression
@02cddWLMScenariosTest

Feature: 03 Verifying specific CDD contributions for scored customers (ODD) customers (with WLM alerts)

  Scenario Outline: Verify WLM Crime risk scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I adjust Crime Terror flag with "<ctFlag>"
    And I wait here for: "200" seconds
#    And I wait for the "<customerID>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"

    Examples:
      | customerREF              | customerID           | checkName      | ctFlag | value  |
      | P_WLMCRIME_P01_00038_REF | P_WLMCRIME_P01_00038 | WLM Crime Risk | Yes    | 150000 |
      | C_WLMCRIME_P01_00038_REF | C_WLMCRIME_P01_00038 | WLM Crime Risk | Yes    | 150000 |
#      | P_WLMCRIME_P01_80061_REF | P_WLMCRIME_P01_80061 | WLM Crime Risk | Yes    | 55000 |
#      | C_WLMCRIME_P01_80061_REF | C_WLMCRIME_P01_80061 | WLM Crime Risk | Yes    | 55000 |

  Scenario Outline: Verify On other watchlist scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I adjust On Other Watchlist flag with "<oowFlag>"
    And I wait here for: "200" seconds
#    And I wait for the "<customerID>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"

    Examples:
      | customerREF                  | customerID               | checkName                  | oowFlag | value  |
      | P_ONOTHERWATCH_P01_00038_REF | P_ONOTHERWATCH_P01_00038 | On Other Watch List 1 Risk | Yes     | 150000 |
      | C_ONOTHERWATCH_P01_00038_REF | C_ONOTHERWATCH_P01_00038 | On Other Watch List 1 Risk | Yes     | 150000 |
#      | P_ONOTHERWATCH_P01_80061_REF | P_ONOTHERWATCH_P01_80061 | On Other Watch List 1 Risk | Yes     | 55000 |
#      | C_ONOTHERWATCH_P01_80061_REF | C_ONOTHERWATCH_P01_80061 | On Other Watch List 1 Risk | Yes     | 55000 |

  Scenario Outline: Verify PEP Type scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I adjust PEP flag with "Yes"
    And I adjust PEP type flag with "<pepType>"
    And I wait here for: "200" seconds
#    And I wait for the "<customerID>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"

    Examples:
      | customerREF                | customerID             | checkName         | pepType       | value  |
      | P_PEPTYPEWLM_P01_00038_REF | P_PEPTYPEWLM_P01_00038 | WLM PEP Type Risk | International | 150000 |
#      | P_PEPTYPEWLM_P01_80061_REF | P_PEPTYPEWLM_P01_80061 | WLM PEP Type Risk | International | 55000 |

  Scenario Outline: Verify WLM Sanctioned Risk scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I adjust sanctioned flag with "<sncFlag>"
    And I wait here for: "200" seconds
#    And I wait for the "<customerID>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"
    Examples:
      | customerREF                 | customerID              | checkName           | sncFlag | value  |
      | P_WLMSANCTION_P01_00038_REF | P_WLMSANCTION_P01_00038 | WLM Sanctioned Risk | Yes     | 150000 |
      | C_WLMSANCTION_P01_00038_REF | C_WLMSANCTION_P01_00038 | WLM Sanctioned Risk | Yes     | 150000 |
#      | P_WLMSANCTION_P01_80061_REF | P_WLMSANCTION_P01_80061 | WLM Sanctioned Risk | Yes     | 55000 |
#      | C_WLMSANCTION_P01_80061_REF | C_WLMSANCTION_P01_80061 | WLM Sanctioned Risk | Yes     | 55000 |

  Scenario Outline: Verify WLM PEP Status scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I adjust PEP flag with "<pepFlag>"
    And I wait here for: "200" seconds
#    And I wait for the "<customerID>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"
    Examples:
      | customerREF                  | customerID               | checkName           | pepFlag | value  |
      | P_WLMPEPSTATUS_P01_00038_REF | P_WLMPEPSTATUS_P01_00038 | WLM PEP Status Risk | Yes     | 150000 |
#      | P_WLMPEPSTATUS_P01_80061_REF | P_WLMPEPSTATUS_P01_80061 | WLM PEP Status Risk | Yes     | 55000 |

  Scenario Outline: Verify Manual Risk Adjustment scenario through batch
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerREF>"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Additional Information Received" reason on Customer Details Page
    And I wait here for: "200" seconds
    Then I assert that "<checkName>" is contributing for "<customerID>" with "<value>"

    Examples:
      | customerREF                | customerID             | checkName              | value |
      | P_MANUALRISK_P01_00038_REF | P_MANUALRISK_P01_00038 | Manual Risk Adjustment | 150   |
      | C_MANUALRISK_P01_00038_REF | C_MANUALRISK_P01_00038 | Manual Risk Adjustment | 150   |
#      | P_MANUALRISK_P01_80061_REF | P_MANUALRISK_P01_80061 | Manual Risk Adjustment | 150   |
#      | C_MANUALRISK_P01_80061_REF | C_MANUALRISK_P01_80061 | Manual Risk Adjustment | 150   |
