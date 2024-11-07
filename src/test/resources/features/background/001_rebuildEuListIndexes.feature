#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@RebuildEuListIndexes
@QuickRegressionAlerts

Feature: Watchlist Manager Standard List Rebuild indexes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Creating RBI admin
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I wait here for: "1" seconds
    And I enter value: "rbi-admin" to text field with title: "Login"
    And I check and create RBI admin

    Examples:
      | user      |
      | admin     |

  Scenario Outline: Add entity to "AVAL_local_blacklist_new" List
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard List"
    And I wait here for: "1" seconds
    And I enter value: "AVAL_local_blacklist_new" to text field with title: "List Name"
    And I click link with title: "List Name: AVAL_local_blacklist_new"
    And I wait here for: "1" seconds
    And I check and add example entity

    Examples:
      | user      |
      | rbi-admin |

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "AVAL_local_blacklist_new"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard List"
    And I wait here for: "1" seconds
    And I enter value: "AVAL_local_blacklist_new" to text field with title: "List Name"
    And I click link with title: "List Name: AVAL_local_blacklist_new"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_SearchIndexessys_wlm_button_RebuildIndexes2_spanicon"
    And I wait here for: "1" seconds
    And I click button with label: "Rebuild Indexes"
    Then I see section with name: "List Details"

    Examples:
      | user      |
      | rbi-admin |

  Scenario Outline: Watchlist Manager Standard List Rebuild indexes for "EU_GROUP"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "1" seconds
    And I enter value: "EU_GROUP" to text field with title: "List Name"
    And I click link with title: "List Name: EU_GROUP"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_SearchIndexessys_wlm_button_RebuildIndexes2_spanicon"
    And I wait here for: "1" seconds
    And I click button with label: "Rebuild Indexes"
    Then I see section with name: "List Details"

    Examples:
      | user      |
      | rbi-admin |

  Scenario Outline: Check if User has default Alert Status filter "All Status"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by text: "Transaction Worklist Preferences"
    And I select value: "All Status" from dropdown list with name: "ALERT_STATUS"
    And I select first value from dropdown list with name: "ALERT_SOURCE"
    And I click element by id: "Save and Perform_spanicon"

    Examples:
      | user      |
      | rbi-admin |



