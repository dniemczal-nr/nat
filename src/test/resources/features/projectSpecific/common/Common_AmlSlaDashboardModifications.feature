@all
#@common
@P2
@Common_AmlSlaDashboardModifications

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"

    # msg sent in prerequirements

    # WORK IN PROGRESS

  # Test 1
  # Visibility of Menu Items tested in Smoke_MenuItemsValidation.feature

  @DNBPLATMIG-5381_1
  Scenario Outline: Navigation to new Dashboard Pages
    When I select menu option: "<menuItem>" to call screen
    Then I see page with title: "<pageTitle>"
    And I logout from application

    Examples:
      | menuItem                                                                                   | pageTitle                        |
      | Dashboards->Alerts dashboards->SLA Dashboard                                               | Alerts SLA Dashboard             |
      | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->AML Alerts SLA Dashboard         | AML Alerts SLA Dashboard         |
      | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard | WLM/CDD PEP Alerts SLA Dashboard |


  @DNBPLATMIG-5381_1
  Scenario: Validation of links on the top right corner
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    Then I see element with label: "View: Alerts List"
    And I see element with label: "AML Scenarios SLA"
    And I see element with label: "WLM/CDD Scenarios SLA"
    And I see element with label: "SLA Maintenance"
    And I see element with label: "Alerts SLA Dashboard"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario: Presence of sections
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    Then I see section with name: "Search criteria for dashboard and list view"
    And I see section with name: "Search criteria for dashboard"
    And I see section with name: "Alerts Dashboard"
    And I see tab with label: "List View - Upcoming overdue alerts"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario Outline: Getting amount of alerts from SLA Dashboard Page
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I select value: "<firstValue>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "<secondValue>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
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
      | menuOption                       | tab                              | firstValue                | secondValue             |
      | AML Alerts SLA Dashboard         | Alerts Dashboard                 | AML - External            | AML - External Employee |
      | WLM/CDD PEP Alerts SLA Dashboard | WLM/CDD PEP Alerts SLA Dashboard | WLM - Employee            |                         |
      | WLM/CDD PEP Alerts SLA Dashboard | CDD Alerts Dashboard             | CDD - Customer Acceptance | CDD - Employee          |

  @DNBPLATMIG-5381_1
  Scenario Outline: Veryfing total sum for adding Org Unit
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I select value: "Norway LC" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I select value: "<firstType>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "<secondType>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I click on tab with label: "List View - Upcoming overdue alerts"
    And I am getting total sum from SLA Dashboard Page
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboards (Inactive)-><menuOption>" to call screen
    And I select value: "Norway LC" from tokenized list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch"
    And I click on tab with part of label: "<tab>"
    And I click button with label: "Search"
    When I click on tab with label: "List View - Upcoming overdue alerts"
    Then I assert that total sum from Dashboard Inactive Page is the same as on SLA Dashboard Page
    And I logout from application

    Examples:
      | menuOption                       | tab                  | firstType                 | secondType              |
      | WLM/CDD PEP Alerts SLA Dashboard | CDD Alerts Dashboard | CDD - Customer Acceptance | CDD - Employee          |
      | WLM/CDD PEP Alerts SLA Dashboard | WLM Alerts Dashboard | WLM - Employee            |                         |
      | AML Alerts SLA Dashboard         | Alerts Dashboard     | AML - External            | AML - External Employee |

    # Filtering covered under ticket DNBPLATMIG-4451

  @DNBPLATMIG-5381_1
  Scenario: Dates validation
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I select value: "TO_CHAR(ADD_MONTHS(SYSDATE,-1), 'MM/DD/YYYY')" from "DUAL" where "1=1" and store it as a variable: "monthAgo"
    And I select value: "TO_CHAR(SYSDATE, 'MM/DD/YYYY')" from "DUAL" where "1=1" and store it as a variable: "currentDate"
    Then I see value: "[monthAgo]" in date field: "WW_CREATION_TIMESTAMP_FROM"
    And I see value: "[currentDate]" in date field: "WW_CREATION_TIMESTAMP_TO"
    When I click on link with text: "View: Alerts List"
    Then I see value: "[monthAgo]" in date field: "WW_CREATION_TIMESTAMP_FROM"
    And I see value: "[currentDate]" in date field: "WW_CREATION_TIMESTAMP_TO"
    And I logout from application

  @DNBPLATMIG-5381_1
  Scenario Outline: Hyperlinks validation
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I click on link with text: "View: Alerts List"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "<typeSubtype>" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "<fieldToClick>" in section name: "Alerts List"
    Then I see page with title: "EIM: <pageTitle>"
    And I logout from application

    Examples:
      | typeSubtype               | fieldToClick     | pageTitle                       |
      | AML - Suspicious Activity | ALERT_IDENTIFIER | AML - Suspicious Activity Alert |
      | AML - Suspicious Activity | CUSTOMER_NAME    | EIM: Customer:                  |

    # TODO - Export CSV

  @DNBPLATMIG-5381
  Scenario Outline: Storing alert data
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on tab with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

    Examples:
      | custID         |
      | DNBPLATMIG5381 |

  @DNBPLATMIG-5381
  Scenario Outline: Storing alert data
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    # has to be 4 Matches, that's why there is dedicated customer
    And I click on tab with label: "Matches (4) for Alert"

    Examples:
      | custID         |
      | DNBPLATMIG5381 |

