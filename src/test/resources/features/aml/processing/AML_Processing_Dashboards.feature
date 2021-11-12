@all
@common
@P2
@Dashboard
Feature: [AML][P2] Processing - Dashboard

  Background:
    Given I open environment

  @DNBPLATMIG-493
  @DNBPLATMIG-866
  Scenario:  Dashboards - New functionality on Cases Dashboard
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
#    And I create new AML Case with narrativeCase: "test for dashboards AML", type: "AML", organizationUnit: "Norway Eiendom"
    And I create new AML Case with narrativeCase: "test for dashboard AML - Manual", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Clear"
    And I enter value: "01/23/2020" to text field: "CREATION_DATE_FROM"
    And I select current date to
    When I run test for following jira stories: "DNBPLATMIG-634"
    And I select value: "Submission Failed" from tokenized list with name: "DNB_EIM__CasesDashboardStatus_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
    And I click button with label: "Search"
    And I click button with label: "Clear"
    And I select current date from
    And I select current date to
    When I run test for following jira stories: "DNBPLATMIG-770,DNBPLATMIG-768"
    And I select value: "AML - Manual" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
    And I click button with label: "Search"
    And I see value: "AML_MANUAL" in field: "dc-table-column _3" in row: "2" in form name: "DNB_EIM__CasesDashboardForm"
    And I click button with label: "Clear"
    When I run test for following jira stories: "DNBPLATMIG-529,DNBPLATMIG-770,DNBPLATMIG-768"
    And I select current date from
    And I select current date to
    And I select value: "AML - Manual" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
    And I click button with label: "Search"
    And I see value: "AML_MANUAL" in field: "dc-table-column _3" in row: "2" in form name: "DNB_EIM__CasesDashboardForm"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1061
  Scenario:  Dashboards - New functionality on Alerts Dashboard
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "AML - External" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch"
    And I select value: "New" from tokenized list with name: "EIM__AlertsDashboardStatus_tokenised_dropdown_EIM_AlertsDashboardSearch"
    And I select value: "Closed" from tokenized list with name: "EIM__AlertsDashboardStatus_tokenised_dropdown_EIM_AlertsDashboardSearch"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2673
  Scenario:  Dashboards - Field value access denied in Main customer column
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I do not see certain value: "field.value.access.denied" in column name: "Main Subject Name" in section: "Cases Dashboard"
    And I logout from application
    Then I am on login page
