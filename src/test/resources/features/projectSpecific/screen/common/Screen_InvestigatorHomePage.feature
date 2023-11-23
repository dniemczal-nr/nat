@all
@aml
@P2
@Investigator_HomePage
Feature: [CDD][P2] Screen Common - Investigator HomePage

  Background:
    Given I open environment

  @DNBPLATMIG-1694_Prerequirements
  Scenario Outline: [DNBPLATMIG-1694] Creating case with status Pending Approval Altinn
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "BEAST", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I click AML Key Action button with label: "Create Altinn Report"
    And I select first value from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Submit to Altinn"
    Then I see section with name: "Action Comment Section"
    When I click button with label: "Submit"
    Then I see case status: "Pending Approval Altinn"
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |

  @DNBPLATMIG-1694
  Scenario Outline: [DNBPLATMIG-1694] I check HomePage for Investigators - status: <status>
    When I log into application by login: "aml_invest" and password: "Password1"
    Then I see section with name: "Case List"
    When I enter value: "<status>" to filter field: "Status"
    Then I see value: "<status>" in column: " STATUS_NAME" in row: "1" in section name: "Case List"
    And I logout from application

    Examples:
      | status                  |
      | Pending approval Altinn |
      | Altinn Review           |
      | Submission Failed       |

  @DNBPLATMIG-1694
  Scenario Outline: [DNBPLATMIG-1694] I check HomePage for Investigators - no Altinn Accepted status
    When I log into application by login: "aml_invest" and password: "Password1"
    Then I see section with name: "Case List"
    When I enter value: "<status>" to filter field: "Status"
    Then I do not see any value in column name: "Status" in section: "Case List"
    And I logout from application

    Examples:
      | status          |
      | Altinn Accepted |

  @DNBPLATMIG-2605
  Scenario: [AC S1][DNBPLATMIG-2605] Home page - WLM Alerts CDD/ODD tab - missing data
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I see following columns in section
      | COLUMN NAME   | SECTION NAME       |
      | Customer ID   | WLM Alerts CDD/ODD |
      | Customer Name | WLM Alerts CDD/ODD |
      | Alert Date    | WLM Alerts CDD/ODD |
      | Input Data    | WLM Alerts CDD/ODD |
    Then I logout from application

  @DNBPLATMIG-2023
  Scenario: [AC S1][DNBPLATMIG-2023] Recommend to reject status alerts presence in home page for all users
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I go to Home Page
    When I enter value: "Recommend To Reject" to filter field: "Status"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "CDD Alerts"
    Then I logout from application

  @DNBPLATMIG-3103
  Scenario: [AC S1][DNBPLATMIG-3103] I check HomePage Excel export
    When I log into application by login: "admin" and password: "password"
    And I see icon button with hint: "Export to CSV"
    And I enter value: "Person" to filter field: "Customer Type"
    And I see any value in field: "ALERT_IDENTIFIER" in row: "1" in section: "outerSectionDNB_AML_HMPG_CDDAlerts"
    And I enter value: " " to filter field: "Customer Type"
    And I enter value: "Score" to filter field: "Alert Info"
    And I see any value in field: "ALERT_IDENTIFIER" in row: "1" in section: "outerSectionDNB_AML_HMPG_CDDAlerts"
    Then I logout from application

  @DNBPLATMIG-3116
  Scenario: [AC S4][DNBPLATMIG-3116] Export to Excel from Home Page: WLM Alerts CDD/ODD, New Relationships To Evaluate, Expired Relationships to Evaluate
    When I log into application by login: "admin" and password: "password"
    And I go to Home Page
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I see icon button with hint: "Export to CSV"
    And I click on tab with label: "New Relationships To Evaluate"
    And I see icon button with hint: "Export to CSV"
    And I click on tab with label: "Expired Relationships to Evaluate"
    And I see icon button with hint: "Export to CSV"
    Then I logout from application

  @DNBPLATMIG-3104
  Scenario: [AC S4][DNBPLATMIG-3104] New columns in the WLM Batch Alerts and WLM Alerts CDD/ODD tabs at the HomePage
    When I log into application by login: "admin" and password: "password"
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I see column with name: "Source"
    Then I logout from application

  @DNBPLATMIG-3535
  Scenario Outline: [AC S7][DNBPLATMIG-3535] Investigator Home Page not working
    When I log into application by login: "aml_invest" and password: "Password1"
    And I go to Home Page
    Then I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I enter value: "<filteredValue>" to filter field: "Assigned to"
    Then I am validating filtering for column with fieldname: "ASSIGNED_TO" and value: "<filteredValue>"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I go to Home Page
    Then I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I enter value: "<filteredValue>" to filter field: "Assigned to"
    Then I am validating filtering for column with fieldname: "ASSIGNED_TO" and value: "<filteredValue>"
    And I logout from application

    Examples:
      | filteredValue  |
      | admin lastname |
