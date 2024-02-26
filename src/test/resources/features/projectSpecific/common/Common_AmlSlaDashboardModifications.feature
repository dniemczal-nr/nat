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

  @DNBPLATMIG-5381
  Scenario Outline: Navigation to new Dashboard Pages
    When I select menu option: "<menuItem>" to call screen
    Then I see page with title: "<pageTitle>"
    And I logout from application

    Examples:
      | menuItem                                                                                 | pageTitle                        |
      | Dashboard->Alerts Dashboard->SLA Dashboard                                               | Alerts SLA Dashboard             |
      | Dashboard->Alerts Dashboard->SLA Dashboards (Inactive)->AML Alerts SLA Dashboard         | AML Alerts SLA Dashboard         |
      | Dashboard->Alerts Dashboard->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard | WLM/CDD PEP Alerts SLA Dashboard |


  @DNBPLATMIG-5381
  Scenario: Validation of links on the top right corner
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    Then I see element with label: "View: Alerts List"
    And I see element with label: "AML Scenarios SLA"
    And I see element with label: "WLM/CDD Scenarios SLA"
    And I see element with label: "SLA Maintenance"
    And I see element with label: "Alerts SLA Dashboard"
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Presence of sections
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    Then I see section with name: "Search criteria for dashboard and list view"
    And I see section with name: "Search criteria for dashboard"
    And I see section with name: "Alerts Dashboard"
    And I see section with name: "List View - Upcoming overdue alerts"
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Validation of section Search criteria for dashboard and list view
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    # Org-Unit dropdown
    Then I see empty dropdown list with name: "DNB_AML_AlertsSLADashOrgUnitsSearch" by default
    # Type-SubType dropdown
    And I see empty dropdown list with name: "DNB_AlertsSLA_DashboardTypeSubType" by default
    And I select value: "AML - External" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - External Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - Suspicious Activity" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "CDD - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "WLM - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "WLM - Sanctions & PEP" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Getting amount of alerts from SLA Dashboard Page - AML
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    And I select value: "AML - External" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - External Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "AML - Suspicious Activity" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Veryfing amount of alerts - AML
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboards (Inactive)->AML Alerts SLA Dashboard" to call screen
    Then I see stored amount of alerts on Dashboard inactive pages
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Getting amount of alerts from SLA Dashboard Page - WLM
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    And I select value: "WLM - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "WLM - Sanctions & PEP" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Veryfing amount of alerts - WLM
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard" to call screen
    Then I see stored amount of alerts on Dashboard inactive pages
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Getting amount of alerts from SLA Dashboard Page - CDD
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboard" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I select value: "CDD - Employee" from tokenized list with name: "DNB_AlertsSLA_DashboardTypeSubType"
    And I click button with label: "Search"
    And I am getting amount of alerts on SLA Dashboard Page
    And I logout from application

  @DNBPLATMIG-5381
  Scenario: Veryfing amount of alerts - CDD
    When I select menu option: "Dashboard->Alerts Dashboard->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard" to call screen
    And I click on tab with label: "CDD Alerts Dashboard"
    Then I see stored amount of alerts on Dashboard inactive pages
    And I logout from application

    # ptk 17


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

