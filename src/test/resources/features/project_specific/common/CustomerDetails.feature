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
    And I store value in field: " CUSTOMER_CATEGORY" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I see part of value: "Personal Customer" in field: "pairRight fieldspan_EIM_CustDetHeadSummary_sumInfo "
    And I see value: "[CUSTOMER_CATEGORY]" in field: "CUSTOMER_CATEGORY_DESC"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3008
  Scenario: For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in
  Alerts section (AML)
    When I log into application by login: "aml_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I see tab with label: "All Alerts"
    And I see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I see tab with label: "AML - All Orgs"
    And I see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (CDD)
    When I log into application by login: "cdd_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I see tab with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I see tab with label: "Open CDD/KYC Alerts"
    And I see tab with label: "CDD - All Orgs"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (ODD)
    When I log into application by login: "odd_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I see tab with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I see tab with label: "Open CDD/KYC Alerts"
    And I see tab with label: "ODD - All Orgs"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (WLM Batch)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I see tab with label: "All Alerts"
    And I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I see tab with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    And I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    And I see tab with label: "WLM - All Orgs"
    And I see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers Screen in Alerts
  section (Cases)
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I do not see tab with label: "Alerts"
    And I do not see tab with label: "Alerts - All Orgs"
    And I logout from application

