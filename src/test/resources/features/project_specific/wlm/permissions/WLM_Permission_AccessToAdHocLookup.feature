@all
@wlm
@P2
@S13
@WLM_AccessToAdhocLookup
Feature: [WLM][P2][DNBPLATMIG-4638] Permission - Access to AdHoc lookup

  Background:
    Given I open environment
    When I log into application by login: "test_lookup" and password: "Password1"

  @DNBPLATMIG-4638_1
  Scenario Outline: [AC S13] Validating pages
    When I select menu option: "<menuPath>" to call screen
    Then I see page with title: "<pageTitle>"
    And I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | CUST_CN            | DS_ID               |
      | CUST_DE            | DS_ID               |
      | CUST_DK            | DS_ID               |
      | CUST_FI            | DS_ID               |
      | CUST_GB            | DS_ID               |
      | CUST_NENO          | DS_ID               |
      | CUST_NO            | DS_ID               |
      | CUST_SE            | DS_ID               |
      | CUST_SG            | DS_ID               |
      | CUST_US            | DS_ID               |
      | CUST_VALIDATION    | DS_ID               |
      | DS_US              | DS_ID               |
      | FREETEXT_SCREENING | DS_ID               |
      | SWIFT              | DS_ID               |
      | SWIFT_ISO_20022_US | DS_ID               |
      | SWIFT_US           | DS_ID               |
    And I logout from application

    Examples:
      | menuPath                                     | pageTitle     |
      | Watchlist Manager->Ad hoc Lookup             | Ad hoc Lookup |
      | Watchlist Manager->Processing->Single Lookup | Single Lookup |

  @DNBPLATMIG-4638_2
  Scenario Outline: [AC S13] Generating alert
    When I select menu option: "Watchlist Manager->Ad hoc Lookup" to call screen
    And I select value: "<alertSort>" from dropdown list: "DS_ID"
    And I click button with label: "Change"
    And I enter following values in text fields
      | VALUE    | FIELD NAME   |
      | <value1> | <fieldName1> |
      | <value2> | <fieldName2> |
      | <value3> | <fieldName3> |
    And I click button with label: "Perform"
    And I click icon button with hint: "Alert ID"
    And I click on link in row: "1" in field "AlertIdentifier" in popup name: "List of Alerts"
    Then I see page with title: "EIM: Alert: WSS"
    And I logout from application

    Examples:
      | alertSort | value1                        | value2                        | value3                        | fieldName1 | fieldName2 | fieldName3 |
      | SWIFT_US  | REVOLUTIONARY ORGANIZATION 17 | REVOLUTIONARY ORGANIZATION 17 | REVOLUTIONARY ORGANIZATION 17 | 50_na      | 50b        | 50l        |

  @DNBPLATMIG-4638_3
  Scenario: [AC S13] Alert validation
    When I go to Alert with id: "WSS*"
    Then I see following values in field
      | VALUE | FIELD NAME         |
      | 50_na | map-table-key-cell |
      | 50b   | map-table-key-cell |
      | 50l   | map-table-key-cell |
      | 50l   | map-table-key-cell |
    And I see following values in table
      | VALUE                         | FIELD NAME          | ROW NUMBER | SECTION NAME  |
      | REVOLUTIONARY ORGANIZATION 17 | platformHighlighted | 1          | Parsed Fields |
      | REVOLUTIONARY ORGANIZATION 17 | platformHighlighted | 2          | Parsed Fields |
      | REVOLUTIONARY ORGANIZATION 17 | platformHighlighted | 3          | Parsed Fields |
    And I logout from application
