@all
@wlm
@P2
@WLM_DueDateinAlertsDetails
Feature: [WLM][DNBPLATMIG-5916] [EIM SCREENS] WLM Alerts (excluded from SLA logic) have empty Due Date in Alerts Details although they have visible Due Date in Group Work -> All Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-5916
  Scenario Outline: Chack on Check Reason - Sanction only alert
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "SANCTIONS" from tokenized list with name: "DNB_WLM_AlertsSearch_CheckReason_tokenised_dropdown_WLM_AlertsSearch"
    And I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I add the "Due Date" column to the result section on all alerts
    And I add the "Overdue" column to the result section on all alerts
    Then I do not see any value in row: "1" in field with header: "Due Date" in section name: "Matching WLM Alerts"
    And I do not see any value in row: "1" in field with header: "Overdue" in section name: "Matching WLM Alerts"
    When I select the first not locked alert on All Alerts Page
    And I click on tab with label: "Alert Management"
    Then I see value: "" in text field: "DUE_TIMESTAMP"
    When I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I do not see any value in row: "1" in field with header: "Due Date" in section name: "Matching Alerts"
    And I do not see any value in row: "1" in field with header: "Overdue" in section name: "Matching Alerts"

    Examples:
      | login                      | password  |
      | dnb_nor_aml_sla_controller | Password1 |

  @DNBPLATMIG-5916
  Scenario Outline: Check on Customer 1
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "2096044844_TEST_920" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I add the "Due Date" column to the result section on all alerts
    And I add the "Overdue" column to the result section on all alerts
    Then I do not see any value in row: "1" in field with header: "Due Date" in section name: "Matching WLM Alerts"
    And I do not see any value in row: "1" in field with header: "Overdue" in section name: "Matching WLM Alerts"
    When I select the first not locked alert on All Alerts Page
    And I click on tab with label: "Alert Management"
    Then I see value: "" in text field: "DUE_TIMESTAMP"
    When I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I do not see any value in row: "1" in field with header: "Due Date" in section name: "Matching Alerts"
    And I do not see any value in row: "1" in field with header: "Overdue" in section name: "Matching Alerts"

    Examples:
      | login                      | password  |
      | dnb_nor_aml_sla_controller | Password1 |

  @DNBPLATMIG-5916
  Scenario Outline: Check on Customer 2
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "12901050000" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I add the "Due Date" column to the result section on all alerts
    And I add the "Overdue" column to the result section on all alerts
    Then I see any value in field: "DUE_TIMESTAMP" in row: "1" in section: "WLM_AlertsSearchResults"
    And I see any value in field: "OVERDUE" in row: "1" in section: "WLM_AlertsSearchResults"
    And I enter value: "No" to filter field: "Overdue"
    And I select the first not locked alert on All Alerts Page
    And I click on tab with label: "Alert Management"
    Then I see value: "14/08/2024" in text field: "DUE_TIMESTAMP"
    When I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see any value in field: "DUE_TIMESTAMP" in row: "1" in section: "EIM_AlertsSearchResults"
    And I see any value in field: "OVERDUE" in row: "1" in section: "EIM_AlertsSearchResults"

    Examples:
      | login                      | password  |
      | dnb_nor_aml_sla_controller | Password1 |