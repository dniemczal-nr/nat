@all
@cdd_odd
@P2
@CustomerDetailsScreen
Feature: [BASE][P2] Customer Details Screen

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

  @DNBPLATMIG-3297
  Scenario: [AC S3] Customer Screen : 'Account List' should be the default tab and not 'Account Summary'
    When I log into application by login: "admin" and password: "password"
#  1. From an Alert 2. From a Case 3. From Back Office -> Subjects.
    And I go to Customer with id: "26501050000"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I run test for following jira stories: "DNBPLATMIG-2689"
    And I see value: "26501050000" in field: "CUSTOMER_SOURCE_REF_ID"
    And I clear step specific jiras
    And I click arrow icon button with hint: "Create a new AML case on Customer" and choose text link: "AML - Manual"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I click element with label: "Alerts"
    And I click arrow icon button with hint: "Create an Alert on this customer" and choose text link: "AML - Suspicious Activity"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    Then I see at least: "1" rows in section name: "Accounts List"
    And I logout from application

    @DNBPLATMIG-2689
  Scenario: [AC S2] Changes to default view in screens (Alert details screen, Summary page, CDD risk history screen, Risk Score Analysis view)
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "Hanna GRONKIEWICZ WALTZ" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    Then I see value: "System" in field: "cell_CDD_PerformedBy" in row: "1" in section name: "CDD Score History"
    And I see value: "200" in field: "cell_CDD_PerformedBy" in section name: "Score Contributions"
    When I go to Customer with id: "2102115100_TEST_050"
    And I click on tab with label: "CDD Risk"
    Then I see value: "200" in field: "cell_DNB_CDD_InitialPillarScore" in section name: "Score Contributions"
    And I see value: "SC011 Manually Increased AML risk identified" in field: "cell_CDD_ContributionCheckName_1" in section name: "Override (X)"
    And I see value: "0" in field: "cell_CDD_ContributionScore_1" in section name: "Override (X)"
    And I see value: "233.25" in field: "cell_CDD_RiskScore" in section name: "Customer CDD Risk History"
    And I logout from application

  @DNBPLATMIG-3239
  Scenario: [AC S3] Filtering option “Value (>0)” in Transactions-tab is not working as expected.
    When I log into application by login: "admin" and password: "password"
    And I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_ID_WITH_TRA" where "1=1"
    And I go to Customer with id: "[CUSTOMER_ID]"
    And I click element with label: "Transactions"
    And I click button with label: "Clear"
    And I select transaction current date to
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "List View"
    And I see column with name: "Account Balance"
    And I store value in field: "ACCOUNT_BALANCE" in row: "1" in section name: "List View"
    When I click button with label: "Clear"
    And I select transaction current date to
    And I enter value: "[ACCOUNT_BALANCE]" to text field: "AMOUNT_FROM"
    And I enter value: "[ACCOUNT_BALANCE]" to text field: "AMOUNT_TO"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "List View"
    And I logout from application

  @DNBPLATMIG-3397
  Scenario: [AC S7] CustomerId needs to be stored in AlertHeader table for WLM Payment alerts against DS_XX datasources
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "02096044844_TEST_92" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I go to Customer with id: "02096044844_TEST_92"
    And I select value: "CUSTOMER_SOURCE_REF_ID" from "SELECT_USER_DATA" where "customer_id = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID"
    And I select value: "CUSTOMER_NAME" from "SELECT_USER_DATA" where "customer_id = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_NAME]" in field: "Cust_Name"
    And I see value: "WLM Norway" in field: "ORGUNIT"
    And I select value: "CUSTOMER_SEGMENT" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_SEGMENT]" in field: "Subject_Segment"
    And I see value: "Unknown" in field: "CUSTOMER_PEP_FLAG_DESC"
    And I see value: "Low" in field: "CUSTOMER_CDD_RISK"
    And I see value: "No" in field: "RESIDES_ABROAD"
    And I see value: "Norway" in field: "COUNTRY_OF_RESIDENCE"
    And I select value: "SUBJECT_SOURCE_REF_ID" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[SUBJECT_SOURCE_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID"
    And I select value: "SUBJECT_NAME" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[SUBJECT_NAME]" in field: "Cust_Name"
    And I see value: "Customer" in field: "CUSTOMER_CATEGORY_DESC"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "02096044844_TEST_92" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    Then I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I select value: "CUSTOMER_SOURCE_REF_ID" from "SELECT_USER_DATA" where "customer_id = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID"
    And I select value: "CUSTOMER_NAME" from "SELECT_USER_DATA" where "customer_id = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_NAME]" in field: "Cust_Name"
    And I see value: "WLM Norway" in field: "ORGUNIT"
    And I select value: "CUSTOMER_SEGMENT" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[CUSTOMER_SEGMENT]" in field: "Subject_Segment"
    And I see value: "Unknown" in field: "CUSTOMER_PEP_FLAG_DESC"
    And I see value: "Low" in field: "CUSTOMER_CDD_RISK"
    And I see value: "No" in field: "RESIDES_ABROAD"
    And I see value: "Norway" in field: "COUNTRY_OF_RESIDENCE"
    And I select value: "SUBJECT_SOURCE_REF_ID" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[SUBJECT_SOURCE_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID"
    And I select value: "SUBJECT_NAME" from "SELECT_USER_DATA" where "CUSTOMER_ID = 'PMNODN2102115100_PI_007'"
    And I see value: "[SUBJECT_NAME]" in field: "Cust_Name"
    And I see value: "Customer" in field: "CUSTOMER_CATEGORY_DESC"
    Then I logout from application
