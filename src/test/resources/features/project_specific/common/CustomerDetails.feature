@all
@cdd_odd
@P1
@CustomerDetailsScreen
Feature: [BASE][P1] Customer Details Screen

  Background:
    Given I open environment

  @DNBPLATMIG-1882
  Scenario: Screening of customer contacts disponents and RCAs (close associates)
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "WLM Batch Alerts"
    And I store value in field: "SUBJECT_CATEGORY"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I see part of value: "Personal Customer" in field: "pairRight fieldspan_EIM_CustDetHeadSummary_sumInfo "
    And I see value: "[SUBJECT_CATEGORY]" in field: "CUSTOMER_CATEGORY_DESC"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1766
  Scenario: See all alerts on a person in all organizational units the person is a customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "01016000016"
    And I click on tab with label: "Alerts - All Orgs"
    And I see section with name: "AML - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "AML - All Orgs"
    And I click on tab with label: "CDD - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "CDD - All Orgs"
    And I click on tab with label: "ODD - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "ODD - All Orgs"
    And I click on tab with label: "WLM - All Orgs"
    And I do not see any value in column name: "ALERT_IDENTIFIER" in section: "WLM - All Orgs"
    And I click on tab with label: "Alerts"
    And I click arrow icon button with hint: "Create an Alert on this customer" and choose text link: "AML"
    And I select value: "Chile LC" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I click on tab with label: "Alerts"
    And I see value: "Chile LC" in row: "1" in field with header: "Organization Unit" in section name: "All ALerts"
    And I click icon button with hint: "Create an Alert on this customer"
    And I enter value: "Test" to text field: "ALERT_TEXT"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    And I enter value: "99" to text field: "ALERT_SCORE"
    And I enter value: "30/06/2030" to text field: "DUE_DATE"
    And I click button with label: "Save"
    And I logout from application
    When I log into application by login: "holistic_customer" and password: "Password1"
    And I go to Customer with id: "01016000016"
    And I click on tab with label: "Alerts - All Orgs"
    And I see section with name: "AML - All Orgs"
    And I see value: "Chile LC" in row: "1" in field with header: "Organization Unit" in section name: "AML - All Orgs"
    And I click on tab with label: "ODD - All Orgs"
    And I see value: "Norway Eiendom" in row: "1" in field with header: "Organization Unit" in section name: "ODD - All Orgs"
    And I logout from application
    Then I am on login page
