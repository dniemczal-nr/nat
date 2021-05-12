@ignore
@REVIEW_ME
@common
@P1
@DashboardPermissionCDD_ODD
Feature: [BASE][P1] Dashboard Permissions CDD and ODD

  Background:
    Given I open environment

     ########## 1989 Test Case 1 ##########
  @DNBPLATMIG-1989
  Scenario: Test for only "CDD - Customer Acceptance" Alerts available in Alerts dashboards
    When I log into application by login: "cdd_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application
    Then I am on login page

  ########## 1991 Test Case 1 ##########
  @DNBPLATMIG-1991
  Scenario: Test for only "Sanctions & PEP" Alerts available in Alerts dashboards
    When I log into application by login: "wlm_batch_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "Sanctions & PEP" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application
    Then I am on login page

    ########## 1996 Test Case 1 ##########
  @DNBPLATMIG-1996
  Scenario: Test for only "CDD - ODD" Alerts available in Alerts dashboards
    When I log into application by login: "odd_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "CDD - ODD" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application
    Then I am on login page

    ########## Test Case 1 ##########
  @DNBPLATMIG-2403
  Scenario:  DNB ODD Case Dashboard
    When I log into application by login: "test_user_oddcasedashboard" and password: "Password1"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page

########## Test Case 2 ##########
  @DNBPLATMIG-2403
  Scenario:  DNB CDD Case Dashboard
    When I log into application by login: "test_user_cddcasedashboard" and password: "Password1"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page


