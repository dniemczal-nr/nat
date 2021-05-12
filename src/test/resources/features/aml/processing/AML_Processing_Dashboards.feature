@ignore
@REVIEW_ME

@common
@P2
@Dashboard
Feature: [AML][P2] Processing - Dashboard

  Background:
    Given I open environment

#  @DNBPLATMIG-493,DNBPLATMIG-866
#  Scenario:  Dashboards - New functionality on Cases Dashboard
#    When I log into application by login: "testerek12" and password: "Password1"
#    And I create new AML Case with narrativeCase: "test for dashboards AML", type: "AML", organizationUnit: "Norway Eiendom"
#    And I create new AML Case with narrativeCase: "test for dashboard AML - Manual", type: "AML - Manual", organizationUnit: "Norway Eiendom"
#    And I select menu option: "Dashboards->Cases Dashboard" to call screen
#    And I click button with label: "Clear"
#    And I enter value: "01/23/2020" to text field: "CREATION_DATE_FROM"
#    And I select current date to
#    When I run test for following jira stories: "DNBPLATMIG-634"
#    And I select value: "Submission Failed" from tokenized list with name: "DNB_EIM__CasesDashboardStatus_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
#    And I click button with label: "Search"
#    And I click button with label: "Clear"
#    And I select current date from
#    And I select current date to
#    When I run test for following jira stories: "DNBPLATMIG-770,DNBPLATMIG-768"
#    And I select value: "AML" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
#    And I click button with label: "Search"
#    And I see value: "AML" in field: "dc-table-column _3" in row: "1" in section id: "DNB_EIM__CasesDashboardForm"
#    And I click button with label: "Clear"
#    When I run test for following jira stories: "DNBPLATMIG-529,DNBPLATMIG-770,DNBPLATMIG-768"
#    And I select current date from
#    And I select current date to
#    And I select value: "AML - Manual" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch"
#    And I click button with label: "Search"
#    And I see value: "AML_MANUAL" in field: "dc-table-column _3" in row: "1" in section id: "DNB_EIM__CasesDashboardForm"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

#  @DNBPLATMIG-1061
#  Scenario:  Dashboards - New functionality on Alerts Dashboard
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Dashboards->Alerts Dashboard" to call screen
#    And I click section with label: "Alert Attributes"
#    And I select value: "AML-EXTERNAL" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch"
#    And I select value: "New" from tokenized list with name: "EIM__AlertsDashboardStatus_tokenised_dropdown_EIM_AlertsDashboardSearch"
#    And I select value: "Closed" from tokenized list with name: "EIM__AlertsDashboardStatus_tokenised_dropdown_EIM_AlertsDashboardSearch"
#    And I click button with label: "Search"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

  @DNBPLATMIG-1061
  Scenario:  Dashboards - New functionality on Alerts Dashboard
    When I log into application by login: "admin" and password: "password"
    And I logout from application
    Then I am on login page