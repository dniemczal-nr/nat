@all
@cdd_odd
@P1
@CustomerDetailsScreen
Feature: [BASE][P1] Customer Details Screen

  Background:
    Given I open environment

  @DNBPLATMIG-1882
  Scenario: Screening of customer contacts disponents and RCAs (close associates)
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I store value in field: " CUSTOMER_CATEGORY" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "WLM Batch Alerts"
    And I see value: "[ CUSTOMER_CATEGORY]" in field: "CUSTOMER_CATEGORY_DESC"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3008
  Scenario: [AC S1] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers
  Screen in Alerts section (AML)
    When I log into application by login: "aml_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I click element with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click element with label: "Alerts - All Orgs"
    And I click element with label: "AML - All Orgs"
    And I click element with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (CDD)
    When I log into application by login: "cdd_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I click element with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I click element with label: "Open CDD/KYC Alerts"
    And I click element with label: "CDD - All Orgs"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (ODD)
    When I log into application by login: "odd_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I click element with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I click element with label: "Open CDD/KYC Alerts"
    And I click element with label: "ODD - All Orgs"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers
  Screen in Alerts section (WLM Batch)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I click element with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I click element with label: "WLM - All Orgs"
    And I click element with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1] For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (Cases)
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I do not see tab with label: "Alerts"
    And I do not see tab with label: "Alerts - All Orgs"
    And I logout from application

  @DNBPLATMIG-2157
  @DNBPLATMIG-3200
  @DNBPLATMIG-2361
  @DNBPLATMIG-3344
  Scenario: [AC S3] Contributions Pop Up does not have data when Risk is changed
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I enter value: "High" to filter field: "CDD Risk"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in section name: "Biographical Summary"
    #CDD Risk History on CDD Alert
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    And I select value: "Increased" from dropdown list with name: "NEW_ASSIGNED_RISK_LEVEL_ID" in popup section
    And I enter value: "Test risk change" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    And I store value in field: "cell_CDD_RiskSource" in row: "1" in section name: "Customer CDD Risk History"
    And I store value in field: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section name: "Customer CDD Risk History"
    Then I see value: "Increased" in field: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section name: "Customer CDD Risk History"
    And I see value: "Manual" in field: "cell_CDD_RiskSource" in row: "1" in section name: "Customer CDD Risk History"
    #CDD Risk History on CDD Risk tab -> customer
    When I run test for following jira stories: "DNBPLATMIG-3200"
    When I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in section name: "Score Contributions"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in section id: "CDD_CustRiskHead"
    When I run test for following jira stories: "DNBPALTMIG-2361"
    When I click element with label: "Override "
    Then I see no rows in section name: "Override "
    When I click element with label: "Geography "
    Then I see no rows in section name: "Geography "
    When I click element with label: "Customer "
    Then I see no rows in section name: "Customer "
    When I click element with label: "Channel "
    Then I see no rows in section name: "Channel "
    When I click element with label: "Product "
    Then I see no rows in section name: "Product "
    And I clear step specific jiras
    #Check old risk
    When I run test for following jira stories: "DNBPLATMIG-3200"
    When I click on link in row: "2" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    And I store value in field: "cell_CDD_AssignedRiskLevel_1" in row: "2" in section name: "Customer CDD Risk History"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in section name: "Score Contributions"
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in section id: "CDD_CustRiskHead"
    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    And I store value in field: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section name: "Customer CDD Risk History"
    And I clear step specific jiras
    #Customer CDD Risk History -> CDD Risk Score Analysis
    When I click on link with text: "Risk Score Analysis"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I see value: "[cell_CDD_RiskSource]" in field: "cell_CDD_RiskSource_2" in row: "1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "cell_CDD_AssignedRiskLevel_2" in row: "1" in section id: "CDD_CDDScoreHistoryRight_listTable"
    And I see value: "[cell_CDD_RiskSource]" in field: "cell_CDD_RiskSource_3" in row: "1" in section id: "CDD_CDDScoreHistoryRight_listTable"
    #CDD: Search Customer Score -> Customer Score History
    When I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-3344"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "RISK_LEVEL" in row: "1" in section name: "Result"
    When I click on first link in field "CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    Then I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore" in row: "1" in section name: "CDD Score History"
    And I see value: "[cell_CDD_RiskSource]" in field: "cell_DNB_CDD_RiskSource_OnSearchCustScore" in row: "1" in section name: "CDD Score History"
    #Customer Details > Main KYC/CDD Risk Factors
    And I click on link with text: "[CUSTOMER_SOURCE_REF_ID]"
    And I click on tab with label: "Summary"
    And I click icon button with hint: "CDD Risk" in section with name: "Main KYC/CDD Risk Factors"
    Then I see value: "[cell_CDD_RiskSource]" in field: "RISK_SOURCE" in popup section
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in popup section
    And I click icon button with hint: "Close"
    #CDD Risk History on CDD Alert
    When I click on tab with label: "Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click on tab with label: "CDD Score History"
    Then I see value: "[cell_CDD_RiskSource]" in field: "cell_CDD_RiskSource" in row: "1" in section name: "CDD Score History"
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "cell_CDD_AlertBO_CDDRisk" in row: "1" in section name: "CDD Score History"
    #CDD Risk pop-up on CDD Alert > Subject Details
    When I click icon button with hint: "CDD Risk"
    Then I see value: "[cell_CDD_RiskSource]" in field: "RISK_SOURCE" in popup section
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in popup section
    When I click icon button with hint: "Close"
    #HomePage > CDD Alerts section
    And I go to Home Page
    And I click on tab with label: "CDD Alerts"
    And I clear filters on interactive section
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see column with name: "CDD Risk"
    And I click icon button with hint: "CDD Risk", in row: "1" in field "CDD_RISK_POPUP" in section name: "CDD Alerts"
    Then I see value: "[cell_CDD_RiskSource]" in field: "RISK_SOURCE" in popup section
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "CALCULATED_RISK_LEVEL" in popup section
    And I click icon button with hint: "Close"
    #WLM Alert Details > CDD Risk pop-up OK
    When I click on tab with label: "CDD Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I click on first link in field "CUSTOMER_NAME" in section name: "CDD Alerts"
    And I click on tab with label: "Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open WLM Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click icon button with hint: "CDD Risk"
    Then I see value: "[cell_CDD_RiskSource]" in field: "RISK_SOURCE" in popup section
    And I see value: "[cell_CDD_AssignedRiskLevel_1]" in field: "ASSIGNED_RISK_LEVEL" in popup section
    And I click icon button with hint: "Close"
    #HomePage > WLM Batch Alerts
    When I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I clear filters on interactive section
    And I enter value: "CHARLES TAYLOR" to filter field: "Customer Name"
    And I see column with name: "CDD Risk"
    And I click icon button with hint: "CDD Risk", in row: "1" in field "CDD_RISK_POPUP" in section name: "WLM Batch Alerts"
    Then I see value: "System" in field: "RISK_SOURCE" in popup section
    And I see value: "Low" in field: "CALCULATED_RISK_LEVEL" in popup section
    And I click icon button with hint: "Close"
    #Group Work ->All Alerts
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Search"
    And I enter value: "CHARLES TAYLOR" to filter field: "Main Customer"
    And I see column with name: "CDD Risk"
    And I click icon button with hint: "CDD Risk", in row: "1" in field "CDD_RISK_POPUP" in section name: "Matching Alerts"
    Then I see value: "System" in field: "RISK_SOURCE" in popup section
    And I see value: "Low" in field: "ASSIGNED_RISK_LEVEL" in popup section
    And I click icon button with hint: "Close"
    And I logout from application

  @DNBPLATMIG-3362
  Scenario Outline: [AC S7] Interrogation sign is displaying with ‘Sanctioned’ Label for any corporate/Retail customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<customer>"
    Then I see field with label: "Sanctioned:" in section: "Main KYC/CDD Risk Factors"
    And I do not see field with label: "Sanctioned?:" in section: "Main KYC/CDD Risk Factors"
    And I logout from application
    Then I am on login page

    Examples:
      | customer    |
      | 0101070000A |
      | 144010500   |