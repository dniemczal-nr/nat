@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsNewPageValidation

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications - New Page Validation

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen

  # Test 1
  # Visibility of Menu Items tested in Smoke_MenuItemsValidation.feature
  # Existence of pages tested in Smoke_BasicVeryficationOfAlertsDashboardPages.feature

  @DNBPLATMIG-5381_1
  Scenario: Validation of links on the top right corner
    When I change user: "dnb_aml_analyst" settings if there is force change password screen
    Then I see element with label: "View: Alerts List"
    And I see element with label: "AML Scenarios SLA"
    And I see element with label: "WLM/CDD Scenarios SLA"
    And I see element with label: "SLA Maintenance"
    And I see element with label: "Alerts SLA Dashboard"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario: Presence of sections
    Then I see section with name: "Search criteria for dashboard and list view"
    And I see section with name: "Search criteria for dashboard"
    And I see section with name: "Alerts Dashboard"
    And I see tab with label: "List View - Upcoming overdue alerts"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario Outline: Getting amount of alerts from SLA Dashboard Page - AML
    # All AML values have to be selected. Otherwise test will fail on assertion regarding totalSum
    When I select value: "AML - External" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - External Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - Suspicious Activity" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    Then I check if number of alerts shows correct value
    When I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I click on tab with part of label: "<tab>"
    Then I see stored amount of alerts on Dashboard inactive pages
    When I click on tab with label: "List View - Upcoming overdue alerts"
    Then I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page
    And I logout from application

    Examples:
      | menuOption               | tab              |
      | AML Alerts SLA Dashboard | Alerts Dashboard |

  @DNBPLATMIG-5381_1
  Scenario Outline: Getting amount of alerts from SLA Dashboard Page - CDD
    When I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "CDD - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    Then I check if number of alerts shows correct value
    When I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I click on tab with part of label: "<tab>"
    Then I see stored amount of alerts on Dashboard inactive pages
    When I click on tab with label: "List View - Upcoming overdue CDD alerts"
    Then I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page
    And I logout from application

    Examples:
      | menuOption                       | tab                  |
      | WLM/CDD PEP Alerts SLA Dashboard | CDD Alerts Dashboard |

  @DNBPLATMIG-5381_1
  Scenario Outline: Getting amount of alerts from SLA Dashboard Page - WLM
    When I select value: "<firstValue>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    Then I check if number of alerts shows correct value
    When I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I click on tab with part of label: "<tab>"
    Then I see stored amount of alerts on Dashboard inactive pages
    And I logout from application

    Examples:
      | menuOption                       | tab                  | firstValue     |
      | WLM/CDD PEP Alerts SLA Dashboard | WLM Alerts Dashboard | WLM - Employee |

  @DNBPLATMIG-5381_1
  Scenario Outline: Veryfing total sum for adding Org Unit - AML
    When I select value: "Norway LC" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I select value: "AML - External" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - External Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - Suspicious Activity" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I select value: "Norway LC" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I click on tab with part of label: "<tab>"
    And I click button with label: "Search"
    When I click on tab with label: "<label>"
    Then I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page
    And I logout from application

    Examples:
      | menuOption               | tab              | label                               |
      | AML Alerts SLA Dashboard | Alerts Dashboard | List View - Upcoming overdue alerts |

  @DNBPLATMIG-5381_1
  Scenario Outline: Veryfing total sum for adding Org Unit - CDD
    # any norway value
    When I select value: "Norway Livsforsikring" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "CDD - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I select value: "Norway Livsforsikring" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I click on tab with part of label: "<tab>"
    And I click button with label: "Search"
    When I click on tab with label: "<label>"
    Then I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page
    And I logout from application

    Examples:
      | menuOption                       | tab                  | label                                   |
      | WLM/CDD PEP Alerts SLA Dashboard | CDD Alerts Dashboard | List View - Upcoming overdue CDD alerts |

    # Filtering covered under ticket DNBPLATMIG-4451

  @DNBPLATMIG-5381_1
  Scenario: Dates validation
    When I select value: "TO_CHAR(ADD_MONTHS(SYSDATE,-1), 'MM/DD/YYYY')" from "DUAL" where "1=1" and store it as a variable: "monthAgo"
    And I select value: "TO_CHAR(SYSDATE, 'MM/DD/YYYY')" from "DUAL" where "1=1" and store it as a variable: "currentDate"
    Then I see value: "[monthAgo]" in date field: "WW_CREATION_TIMESTAMP_FROM"
    And I see value: "[currentDate]" in date field: "WW_CREATION_TIMESTAMP_TO"
    When I click on link with text: "View: Alerts List"
    Then I see value: "[monthAgo]" in date field: "WW_CREATION_TIMESTAMP_FROM"
    And I see value: "[currentDate]" in date field: "WW_CREATION_TIMESTAMP_TO"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario Outline: Hyperlinks validation
    When I click on link with text: "View: Alerts List"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "<typeSubtype>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "<fieldToClick>" in section name: "Alerts List"
    Then I see page with title: "EIM: <pageTitle>"
    And I logout from application

    Examples:
      | typeSubtype               | fieldToClick     | pageTitle                       |
      | AML - Suspicious Activity | ALERT_IDENTIFIER | AML - Suspicious Activity Alert |
      | AML - Suspicious Activity | CUSTOMER_NAME    | Customer:                       |

    # TODO - Export CSV