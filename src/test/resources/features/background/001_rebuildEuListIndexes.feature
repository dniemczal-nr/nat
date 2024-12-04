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
    And I open menu item: "Application Builder->New Application"
    And I wait here for: "1" seconds
    And I enter value: "BEAST" to text field with Id: "sys_applicationBuilderCreate__sys_applicationPrefix"
    And I enter value: "BEAST_PERM" to text field with Id: "sys_applicationBuilderCreate__sys_applicationName"
    And I enter value: "BEAST test permissions" to text field with Id: "sys_applicationBuilderCreate__sys_applicationDescription"
    And I click element by id: "Save"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Roles"
    And I click element by id: "base_RoleListbase_RoleCreate10_spanicon"
    And I select value: "BEAST_PERM" from dropdown list with name: "APPLICATION_ID"
    And I enter value: "ES_access" to text field with Id: "base_RoleCreate__base_RoleName"
    And I enter value: "Entity Screen access for BEAST" to text field with Id: "base_RoleCreate__base_RoleDescription"
    And I click element by id: "save"
    And I am on Main Menu
    And I open menu item: "Application Builder->View All Applications"
    And I click on link with text: "<string>"
    And I click element by id: "39829_spanicon"
    And I click element by id: "menuItem_2492"
    And I click element by id: "f2493"
    And I click on link with text: "AlertSearch (0)"
    And I add BEAST role to ES
    And I click element by id: "Save_spanicon"

    Examples:
      | user      |
      | admin     |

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



