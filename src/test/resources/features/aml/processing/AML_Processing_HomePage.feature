@all
@aml
@P2
@AMLHomePage
Feature: [AML][P2][DNBPLATMIG-486][DNBPLATMIG-198] Processing - AML Investigator and Control AML Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-486
    @DNBPLATMIG-198
  Scenario Outline:  Home Page - AML Investigator and Control AML Home Page
    When I log into application by login: "<userLogin>" and password: "Password1"
    And I select value: "TO_CHAR(CURRENT_DATE, 'MM/dd/yyyy')" from "DUAL" where "1=1"
    And I create new Alert with alertDescription: "Description", type: "AML - Manual", organizationUnit: "UK SME", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I link Alert to New Customer as Main Subject with customerId: "<custID>"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see following values in table
      | VALUE       | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | <custName>  | CUSTOMER_NAME | 1          | AML Alerts   |
      | Description | DESCRIPTION   | 1          | AML Alerts   |
      | Medium      | PRIORITY      | 1          | AML Alerts   |
    When I create new Case from Customer: "<custID>" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "UK LC"
    And I go to Home Page
    And I click on tab with label: "AML Alerts"
    # Related Cases icon - workaround because there are shown invisible elements
    And I hove over icon element with id: "popup_DNB_AML_HMPG_AllAlertsrow0__DNB_AML_AlertRelatedCase__EIM_AlertListAlertMayRelatedCases"
    Then I see following values in table in popup section
      | VALUE                                 | FIELD NAME                                           | ROW NUMBER |
      | Under Investigation                   | cell_EIM_AlertListAlertMayRelatedCases_CaseStatus    | 1          |
      | [TO_CHAR(CURRENT_DATE, 'MM/dd/yyyy')] | cell_EIM_AlertListAlertMayRelatedCases_LastUpdatedOn | 1          |
      | <userName>                            | cell_EIM_AlertListAlertMayRelatedCases_CaseOwner     | 1          |
    When I hove over element with title: "Other Details"
    Then I see value: "MANUAL" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_AlertSource" in popup section
    And I see value: "<custID>" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_MainCustId" in popup section
    And I see value: "Personal" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_MainCustType" in popup section
    And I see value: "[TO_CHAR(CURRENT_DATE, 'MM/dd/yyyy')]" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_LastUpdatedOn" in popup section
    And I see value: "<userName>" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_LastUpdatedBy" in popup section
    And I logout from application

    Examples:
      | userLogin         | userName     | custID    | custName           |
      | dnb_aml_uk_invest | aml ukinvest | 220533333 | SCARLETT JOHANSSON | 
