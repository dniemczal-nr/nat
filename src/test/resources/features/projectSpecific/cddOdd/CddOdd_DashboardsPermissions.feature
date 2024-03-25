@all
@cdd_odd
@P1
@DashboardPermissionCDD_ODD
Feature: [BASE][P1] CDD ODD - Dashboard Permissions

  Background:
    Given I open environment

    ########## Test Case 1 and 2 ##########
  @DNBPLATMIG-2403
    @DNBPLATMIG-1339
  Scenario Outline: [DNBPLATMIG-2403][DNBPLATMIG-1339] DNB ODD and CDD Case Dashboard
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "<value>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I select value: "<value>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I select value: "<value>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application

    Examples:
      | user                       | password  | value                     |
      | test_user_oddcasedashboard | Password1 | CDD - ODD                 |
      | test_user_cddcasedashboard | Password1 | CDD - Customer Acceptance |

  @DNBPLATMIG-1347
  @DNBPLATMIG-2456
  Scenario: [AC S3][DNBPLATMIG-1347][DNBPLATMIG-2456] DNB CDD Dashboard - Customers dashboards
    When I log into application by login: "cdd_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Overview" to call screen
    Then I see page with title: "CDD Customer Risk Overview"
    And I select value: "High" from tokenized list with name: "DNB_EIM__CddRiskSearchDash_tokenised_dropdown_DNB_EIM__CDD_CustomerDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-3143"
    And I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Overview" to call screen
    And I select value: "High" from tokenized list with name: "DNB_EIM__CddRiskSearchDash_tokenised_dropdown_DNB_EIM__CDD_CustomerDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
#    And I store value in field: "dc-table-column _1" in row: "1" in section id: "dcDataTable"
#    And I click on link in row: "1" in field "dc-table-column _2" in section id: "dcDataTable"
#    And I see value: "[dc-table-column _1]" in field: "CUSTOMER_SOURCE_REF_ID" in section name: "Biographical Summary"
    And I logout from application
