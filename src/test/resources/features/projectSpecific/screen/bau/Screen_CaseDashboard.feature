@all
@screen
@P2
@CaseDashboardsBAU
Feature: [BAU][P2] Screen BAU - Case Dashboard

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

#  @DNBES-16
#  Scenario: Case Dashboard - Extended date range on case dash board
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
#    And I select current date to
#    And I click button with label: "Search"
#    And I click button with label: "Clear"
#    And I click on tab with label: "List View"
#    And I click on select all rows check box in section name: "List View"
#    And I see checkbox with name: "checkedRow3691" is selected
#    And I logout from application
#    Then I am on login page

  @DNBES-16
    @DNBES-224
  Scenario Outline: [DNBES-16][DNBES-224] Extended date range on case dashboard - creating and validating case
    When I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Other"
    And I click button with label: "Change Reported By"
    And I enter value: "<branchID>" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    Then I see following values in field
      | VALUE        | FIELD NAME                                             |
      | <branchID>   | pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID    |
      | <branchName> | pairRight fieldspan_DNB_AML_Case_ReportingBranchName   |
      | Internal     | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst |
    And I logout from application

    Examples:
      | branchID | branchName  |
      | 000018   | BRANCH 0018 |

  @DNBES-16
    @DNBES-224
  Scenario Outline: [DNBES-16][DNBES-224] Extended date range on case dashboard - Cases Dashboard Page
    When I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select current date to
    And I select value: "OTHR Other" from tokenized list with name: "CasesDashboardOrgunitId"
    And I click button with label: "Search"
    And I click element with label: "List View"
    Then I see following values in table in section with following name
      | VALUE      | FIELD NAME                  | ROW NUMBER | SECTION NAME |
      | Internal   | DNB_REPORTING_EXTERNAL_INST | 1          | List View    |
      | <branchID> | DNB_REPORTING_BRANCH_ID     | 1          | List View    |

    Examples:
      | branchID |
      | 000018   |

  @DNBES-190
  Scenario: [DNBES-190] Search functionality on Altinn Accepted Timestamp in case dashboard
    When I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Clear"
    And I enter value: "10/09/2020" to text field: "ALTINN_ACCEPTED_SEARCH_TO"
    And I click button with label: "Search"
    And I see no data returned in section name: "Cases Dashboard"
    And I click button with label: "Clear"
    And I select current date from
    And I select current date to
    And I enter value: "04/10/2021" to text field: "ALTINN_ACCEPTED_SEARCH_FROM"
    And I enter value: "01/02/2021" to text field: "ALTINN_ACCEPTED_SEARCH_TO"
    And I click button with label: "Search"
    Then I see warning containing message: "Altinn Accepted Timestamp - Date To should be after Date From."
    When I click button with label: "Clear"
    And I select current date from
    And I select current date to
    And I click icon button with hint: "Altinn Accepted Timestamp From Calendar Control"
    And I click button with label: "Today"
    And I click icon button with hint: "Altinn Accepted Timestamp To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on tab with label: "List View"
    And I enter value: "Altinn Accepted" to filter field: "Status"
    Then I see value: "Altinn Accepted" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "List View"
    When I click button with label: "Clear"
    And I select current date from
    And I select current date to
    And I click icon button with hint: "Altinn Accepted Timestamp To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I enter value: "Altinn Accepted" to filter field: "Status"
    Then I see value: "Altinn Accepted" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "List View"
    When I click button with label: "Clear"
    And I select current date from
    And I select current date to
    And I click icon button with hint: "Altinn Accepted Timestamp From Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I enter value: "Altinn Accepted" to filter field: "Status"
    Then I see value: "Altinn Accepted" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "List View"
    And I logout from application

  @DNBPLATMIG-2381
  Scenario: [AC S1][DNBPLATMIG-2381] Internal reason codes in Cases overview
    When I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I click button with label: "Clear"
    And I select value: "Altinn Accepted" from tokenized list with name: "DNB_EIM__CasesDashboardStatus_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1"
    And I select current date to
    And I select current date from
    And I click button with label: "Search"
    Then I see element with label: " Straffebestemmelser"
    And I see element with label: " Modus"
    And I see element with label: " Produkt"
    And I see element with label: " Tiltak"
    And I see column with name: "Straffebestemmelser"
    And I see column with name: "Modus"
    And I see column with name: "Produkt"
    And I see column with name: "Tiltak"
    And I logout from application

