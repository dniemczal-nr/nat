@all
@common
@P2
@Customer
Feature: [AML][P2] Processing - check all new functionality on Customer

  Background:
    Given I open environment

  @DNBPLATMIG-1766
  @DNBPLATMIG-2875
  Scenario: I check Holistic Customer View
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Test Holistic Alert 1", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerId: "02096044844_TEST_23"
    And I create new Alert with alertDescription: "Test Holistic Alert 2", type: "AML - Suspicious Activity", organizationUnit: "Denmark PB", score: "99"
    And I link Alert to New Customer as Main Subject with customerId: "02096044844_TEST_23"
#    And I create new Alert with alertDescription: "Test Holistic Alert 3", type: "CDD - ODD", organizationUnit: "Germany PB", score: "99"
#    And I link Alert to New Customer as Main Subject with customerId: "02096044844_TEST_23"
#    And I create new Alert with alertDescription: "Test Holistic Alert 4", type: "CDD - ODD", organizationUnit: "Norway Eiendom", score: "99"
#    And I link Alert to New Customer as Main Subject with customerId: "02096044844_TEST_23"
    And I create new AML Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "02096044844_TEST_23"
    And I go to Customer with id: "02096044844_TEST_23"
    And I click on tab with label: "Alerts"
    And I see following values in table
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | AML - Suspicious Activity | DOMAIN_CODE | 1          | All Alerts   |
      | AML - Suspicious Activity | DOMAIN_CODE | 2          | All Alerts   |
      | CDD - Customer Acceptance | DOMAIN_CODE | 3          | All Alerts   |
      | WLM - Sanctions & PEP     | DOMAIN_CODE | 4          | All Alerts   |
    And I click on tab with label: "Open AML Alerts"
    And I see following values in table
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME    |
      | AML - Suspicious Activity | DOMAIN_CODE | 1          | Open AML Alerts |
      | AML - Suspicious Activity | DOMAIN_CODE | 2          | Open AML Alerts |
    And I click on tab with label: "Open CDD/KYC Alerts"
    And I see following values in table
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME        |
      | CDD - Customer Acceptance | DOMAIN_CODE | 1          | Open CDD/KYC Alerts |
    And I click on tab with label: "Open WLM Alerts"
    And I see following values in table
      | VALUE                 | FIELD NAME  | ROW NUMBER | SECTION NAME    |
      | WLM - Sanctions & PEP | DOMAIN_CODE | 1          | Open WLM Alerts |
    And I click on tab with label: "Allerts - All Orgs"
    And I click on tab with label: "AML - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "AML - All Orgs"
    And I click on tab with label: "CDD - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "CDD - All Orgs"
    And I click on tab with label: "ODD - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "ODD - All Orgs"
    And I click on tab with label: "WLM - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "WLM - All Orgs"
    And I click on tab with label: "Open AML Alerts"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "Open AML Alerts"
    And I click on tab with label: "Open CDD/KYC Alerts"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "Open CDD/KYC Alerts"
    And I click on tab with label: "Open WLM Alerts"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "Open WLM Alerts"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "02096044844_TEST_23" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I see following columns in section
      | COLUMN NAME | SECTION NAME       |
      | No. Alerts  | Matching Customers |
      | No. Cases   | Matching Customers |
    Then I select value: "NUM_ALERTS" from "SELECT_NUM_ALERTS" where "customer_source_ref_id='02096044844_TEST_23'"
    And I see value: "[NUM_ALERTS]" in field: "NUM_ALERTS" in row: "1" in section name: "Matching Customers"
    Then I select value: "NUM_CASES" from "SELECT_NUM_CASES" where "customer_source_ref_id='02096044844_TEST_23'"
    And I see value: "[NUM_CASES]" in field: "NUM_CASES" in row: "1" in section name: "Matching Customers"
    And I click icon button with hint: "Related Case"
    And I see value: "CHINAMASA, PATRICK" in field: "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in row: "1" in popup section
    And I click on link in row: "1" in field "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in section id: "DNB_AML_CustomerListCaseMayRelatedCases"
    When I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Customers"
    When I run test for following jira stories: "DNBPLATMIG-870"
    And I see value: "Business Sector:" in field: "Business Sector:"
    When I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I add new Item for Address with address type: "Visiting Address", address: "Baker Street"
    When I run test for following jira stories: "DNBPLATMIG-1109"
    And I click element with label: "Audit Log"
    And I select value: "Add Associated Information" from dropdown list with name: "ACTION_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application
    When I am on login page
    And I log into application by login: "holistic_customer" and password: "Password1"
    And I go to Customer with id: "02096044844_TEST_23"
    And I click on tab with label: "Alerts"
#    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "All Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2603"
#    And I can see only alerts with DOMAINS and ORG_UNITS like:
#      | DOMAINS                   | ORG_UNITS |
#      | AML                       | Chile LC  |
#      | AML - Manual              | Chile LC  |
#      | AML - Suspicious Activity | Chile LC  |
#      | AML - External            | Chile LC  |
#      | WLM                       | Norway LC |
#      | WLM - Sanctions & PEP     | Norway LC |
#      | Transaction Filtering     | Norway LC |
#      | ODD - Employee            | Chile LC  |
#      | CDD - Customer Acceptance | Norway PB |
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS      |
      | AML - Suspicious Activity | Norway Eiendom |
    And I click on tab with label: "Open AML Alerts"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS      |
      | AML - Suspicious Activity | Norway Eiendom |
    And I click on tab with label: "Open CDD/KYC Alerts"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "Open CDD/KYC Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2816"
    And I click on tab with label: "Open WLM Alerts"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "Open WLM Alerts"
    And I clear step specific jiras
    And I click on tab with label: "Alerts - All Orgs"
    And I click on tab with label: "AML - All Orgs"
#    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "AML - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS  |
      | AML - Suspicious Activity | Denmark PB |
    And I click on tab with label: "CDD - All Orgs"
#    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "CDD - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS |
      | CDD - Customer Acceptance | Denmark PB |
    And I click on tab with label: "ODD - All Orgs"
#    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "ODD - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "ODD - All Orgs"
    When I run test for following jira stories: "DNBPLATMIG-2816"
    And I click on tab with label: "WLM - All Orgs"
#    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "WLM - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS               | ORG_UNITS  |
      | WLM - Sanctions & PEP | Denmark PB |
    And I clear step specific jiras
    And I click on tab with label: "Open AML Alerts"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS      |
      | AML - Suspicious Activity | Denmark PB |
    And I click on tab with label: "Open CDD/KYC Alerts"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS |
      | CDD - Customer Acceptance | Denmark PB |
    When I run test for following jira stories: "DNBPLATMIG-2816"
    And I click on tab with label: "Open WLM Alerts"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS               | ORG_UNITS  |
      | WLM - Sanctions & PEP | Denmark PB |
    And I clear step specific jiras
    And I logout from application
    When I am on login page
