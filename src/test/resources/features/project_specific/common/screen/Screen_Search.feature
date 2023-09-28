@all
@screen
@P2
@AllAlerts
Feature: [BASE][P2] Screen - Check All Alerts/My Active Alerts search screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-988
  @DNBPLATMIG-2718
  @DNBPLATMIG-3157
  Scenario: [AC S3][DNBPLATMIG-988][DNBPLATMIG-2718][DNBPLATMIG-3157] Check All Alerts/My Active Alerts search screen
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I search for dropdown called: "DOMAIN_ID"
    Then I see value: "CDD" in dropdown list with name: "DOMAIN_ID"
    And I see value: "CDD - Customer Acceptance" in dropdown list with name: "DOMAIN_ID"
    When I select values: "CDD - Customer Acceptance|WLM - Sanctions & PEP" from multi-choice list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Matching Alerts"
    And I see column with name: "Type/Sub-Type"
    When I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    Then I see value: "CDD - Customer Acceptance" in field: "DOMAIN_NAME" in row: "1" in section name: "Matching Alerts"
    When I clear filters on interactive section
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_NAME" in row: "1" in section name: "Matching Alerts"
#    Watch List Manager
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I select values: "WLM - Employee|WLM - Sanctions & PEP" from multi-choice list with name: "DOMAIN_ID"
    When I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Matching WLM Alerts"
    And I see column with name: "Type/Sub-Type"
    When I enter value: "WLM - Employee" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Employee" in field: " DOMAIN_CODE" in row: "1" in section name: "Matching WLM Alerts"
    When I clear filters on interactive section
    And I enter value: "WLM - Sanctions" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Sanctions & PEP" in field: " DOMAIN_NAME" in row: "1" in section name: "Matching WLM Alerts"
    When I clear filters on interactive section
#    My Active Alerts/ Generic View
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I select values: "CDD - Customer Acceptance|WLM - Sanctions & PEP" from multi-choice list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "My Alerts"
    And I see column with name: "Type/Sub-Type"
    When I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    Then I see value: "CDD - Customer Acceptance" in field: " DOMAIN_NAME" in row: "1" in section name: "My Alerts"
    When I clear filters on interactive section
    And I enter value: "WLM - Sanctions" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Sanctions & PEP" in field: " DOMAIN_NAME" in row: "1" in section name: "My Alerts"
#    Watch List Manager
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I select values: "WLM - Employee|WLM - Sanctions & PEP" from multi-choice list with name: "DOMAIN_ID"
    When I click button with label: "Search"
    Then I see at least: "1" rows in section name: "My WLM Alerts"
    And I see column with name: "Type/Sub-Type"
    When I enter value: "WLM - Employee" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Employee" in field: " DOMAIN_NAME" in row: "1" in section name: "My WLM Alerts"
    When I clear filters on interactive section
    And I enter value: "WLM - Sanctions" to filter field: "Type/Sub-Type"
    Then I see value: "WLM - Sanctions & PEP" in field: " DOMAIN_NAME" in row: "1" in section name: "My WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3169
  Scenario: [AC S2][DNBPLATMIG-3169] Error message when viewing audit log from alerts through All Alerts, My Active alerts
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
    And I click AML Key Action button with label: "Assign To Me"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I maximise section: "Search My Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "My Alerts"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

