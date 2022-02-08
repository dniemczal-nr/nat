@all
@common
@P2
@Customer
Feature: [AML][P2] Processing - check all new functionality on Customer

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Customer - New functionality on Customer
    When I run test for following jira stories: "DNBPLATMIG-533,DNBPLATMIG-984,DNBPLATMIG-971"
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Test Alert", type: "AML", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerId: "10201050000"
    And I click element with label: "Alert Details"
    And I click on tab with label: "All Orgs"
    When I run test for following jira stories: "DNBPLATMIG-389"
    And I create new AML Case with narrativeCase: "Test for Customer1", type: "AML", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "10201050000"
    And I click element with label: "Case Details"
    And I store value in field: "CASE_NAME"
    When I run test for following jira stories: "DNBPLATMIG-418"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "10201050000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I see following columns in section
      | COLUMN NAME | SECTION NAME       |
      | No. Alerts  | Matching Customers |
      | No. Cases   | Matching Customers |
    And I see value: "1" in field: "NUM_ALERTS" in row: "1" in section name: "Matching Customers"
    And I see value: "1" in field: "NUM_CASES" in row: "1" in section name: "Matching Customers"
    And I click icon button with hint: "Related Case"
    And I see value: "AIT EL HADI BEN ABDUL KAD" in field: "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in row: "1" in section id: "DNB_AML_CustomerListCaseMayRelatedCases"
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
#    And I see value: "Creating Associated Information 'Addresses'" in field: "cell_EIM_CommentText" in row: "1" in section id: "EIM_CustHistoryAuditLogMatchingListtab"
    And I see at least: "1" rows in section: "EIM_CustHistoryAuditLogMatchingListtab"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-984,DNBPLATMIG-971,DNBPLATMIG-692,DNBPLATMIG-693,DNBPLATMIG-533
#  Scenario:  Customer - Holistic customer view - See all alerts on customer and alert
#    When I log into application by login: "admin" and password: "password"
#    And I go to Customer with name: "%CHADWICK BOSEMAN%"
#    And I click on tab with label: "Alerts"
#    And I click icon button with hint: "Create an Alert on this customer"
#    And I enter value: "Test" to text field: "ALERT_TEXT"
#    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Norway LC" from dropdown list with name: "ORGUNIT_ID"
#    And I click button with label: "Continue"
#    And I enter value: "99" to text field: "ALERT_SCORE"
#    And I click button with label: "Save"
#    And I store value in field: "ALERT_IDENTIFIER"
#    And I hove over element with title: "Alert Details"
#    And I click on link with text: "Subjects"
#    And I click on link in row: "1" in field " CHANGE_MAIN_CUSTOMER" in section name: "Customers"
#    And I go to Customer with name: "%CHADWICK BOSEMAN%"
#    And I click on tab with label: "Alerts"
#    And I click icon button with hint: "Create an Alert on this customer"
#    And I enter value: "Test" to text field: "ALERT_TEXT"
#    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Chile LC" from dropdown list with name: "ORGUNIT_ID"
#    And I click button with label: "Continue"
#    And I enter value: "99" to text field: "ALERT_SCORE"
#    And I click button with label: "Save"
#    And I hove over element with title: "Alert Details"
#    And I click on link with text: "Subjects"
#    And I click on link in row: "1" in field " CHANGE_MAIN_CUSTOMER" in section name: "Customers"
#    And I logout from application
#    And I log into application by login: "test_aml_control" and password: "Password1"
#    And I go to Customer with name: "%CHADWICK BOSEMAN%"
#    And I click on tab with label: "Alerts"
#    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section name: "All Alerts"
#    And I see value: "AML - Suspicious Activity" in field: " DOMAIN_CODE" in row: "1" in section name: "All Alerts"
#    And I see value: "Norway LC" in field: "ORGUNIT" in row: "1" in section name: "All Alerts"
#    And I click on tab with label: "Alerts - All Orgs"
#    And I see value: "Chile LC" in field: " ORGUNIT" in row: "1" in section id: "DNB_EIM_CustomerAlerts_AllAlerts_interactiveListTable_wrapper"
#    And I click on tab with label: "Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Open AML Alerts"
#    And I see value: "AML - Suspicious Activity" in field: " DOMAIN_CODE" in row: "1" in section name: "Open AML Alerts"
#    And I see value: "Norway LC" in field: " ORGUNIT" in row: "1" in section name: "Open AML Alerts"
#    And I click on tab with label: "All Orgs"
#    And I see value: "Chile LC" in field: " ORGUNIT" in row: "1" in section name: "All Orgs"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-1766
  Scenario: I check Holistic Customer View
    When I am on login page
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "5127938123" and name: "%ASALA"
    And I click on tab with label: "Alerts - All Orgs"
    And I see tab with label: "AML - All Orgs"
    And I click on tab with label: "AML - All Orgs"
    And I see no rows in section name: "AML - All Orgs"
    And I see tab with label: "CDD - All Orgs"
    And I click on tab with label: "CDD - All Orgs"
    And I see no rows in section name: "CDD - All Orgs"
    And I see tab with label: "ODD - All Orgs"
    And I click on tab with label: "ODD - All Orgs"
    And I see no rows in section name: "ODD - All Orgs"
    And I see tab with label: "WLM - All Orgs"
    And I click on tab with label: "WLM - All Orgs"
    And I see no rows in section name: "WLM - All Orgs"
    And I click on tab with label: "Alerts"
    And I store values in field: "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I logout from application
    When I am on login page
    And I log into application by login: "holistic_customer" and password: "Password1"
    And I go to Customer with id: "5127938123" and name: "%ASALA"
    And I click on tab with label: "Alerts"
    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "All Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2603"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS                   | ORG_UNITS  |
      | AML                       | Chile LC   |
      | AML - Manual              | Chile LC   |
      | AML - Suspicious Activity | Chile LC   |
      | AML - External            | Chile LC   |
      | WLM                       | Norway LC  |
      | WLM - Sanction & PEP           | Norway LC  |
      | Transaction Filtering     | Norway LC  |
      | CDD - ODD                 | Norway SME |
      | CDD - Customer Acceptance | Norway PB  |
    And I click on tab with label: "Alerts - All Orgs"
    And I click on tab with label: "AML - All Orgs"
    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "AML - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS      | ORG_UNITS  |
      | AML          | Chile SME  |
      | AML - Manual | Finland PB |
      | AML          | Denmark LC |
      | AML          | Bank       |
    And I click on tab with label: "CDD - All Orgs"
    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "CDD - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS      | ORG_UNITS  |
      | CDD - Customer Acceptance | Norway PM  |
      | CDD - Customer Acceptance | Finland PB |
    And I click on tab with label: "ODD - All Orgs"
    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "ODD - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
      | DOMAINS  | ORG_UNITS  |
      | CDD - ODD | Denmark LC |
      | CDD - ODD | Norway PM  |
      | CDD - ODD | Bank       |
    And I click on tab with label: "WLM - All Orgs"
    And I check if all alerts are on saved list: "[ALERT_IDENTIFIER]" in section name: "WLM - All Orgs"
    And I can see only alerts with DOMAINS and ORG_UNITS like:
       | DOMAINS      | ORG_UNITS   |
      | WLM - Sanction & PEP | WLM Norway |
      | WLM - Sanction & PEP | Germany LC |
      | WLM - Sanction & PEP | UK LC      |
      | WLM - Sanction & PEP | Norway SME |
    And I logout from application
    When I am on login page
