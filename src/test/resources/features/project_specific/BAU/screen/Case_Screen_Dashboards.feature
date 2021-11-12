@all
@common
@P2
@CaseDashboardsBAU
Feature: [BAU][P2] Case Dashboard

  Background:
    Given I open environment

  @DNBES-16
  Scenario: Case Dashboard - Extended date range on case dash board
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I do not see any value in following text fields in section name
      | FIELD NAME                  | SECTION NAME     |
      | CREATION_DATE_FROM          | Search for Cases |
      | CREATION_DATE_TO            | Search for Cases |
      | LAST_UPDATED_DATE_FROM      | Search for Cases |
      | LAST_UPDATED_DATE_TO        | Search for Cases |
      | ALTINN_ACCEPTED_SEARCH_FROM | Search for Cases |
      | ALTINN_ACCEPTED_SEARCH_TO   | Search for Cases |
    And I do not see any value in following dropdown list selected by default
      | FIELD NAME |
      | AssignedTo |
      | Satus      |
      | AssignedBy |
      | Domain     |
      | CreatedBy  |
      | OrgunitId  |
    And I select current date to
    And I click button with label: "Search"
    And I click button with label: "Clear"
    And I click on tab with label: "List View"
    And I click on select all rows check box in section name: "List View"
    And I see checkbox with name: "checkedRow3691" is selected
    And I logout from application
    Then I am on login page

@DNBES-16
@DNBES-224
Scenario: Case Dashboard - Extended date range on case dash board
Then I am on login page
When I log into application by login: "admin" and password: "password"
And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Other "
And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
And I do not see any value in following text fields in section name
| FIELD NAME                  | SECTION NAME     |
| CREATION_DATE_FROM          | Search for Cases |
| CREATION_DATE_TO            | Search for Cases |
| LAST_UPDATED_DATE_FROM      | Search for Cases |
| LAST_UPDATED_DATE_TO        | Search for Cases |
| ALTINN_ACCEPTED_SEARCH_FROM | Search for Cases |
| ALTINN_ACCEPTED_SEARCH_TO   | Search for Cases |
And I do not see any value in following dropdown list selected by default
| FIELD NAME |
| AssignedTo |
| Satus      |
| AssignedBy |
| Domain     |
| CreatedBy  |
| OrgunitId  |
And I select current date to
And I select value: "OTHR Other" from tokenized list with name: "CasesDashboardOrgunitId"
And I select value: "Under Investigation" from tokenized list with name: "CasesDashboardStatus"
And I click button with label: "Search"
And I see following values in table in section with following name
| VALUE    | FIELD NAME          | ROW NUMBER | SECTION NAME    |
| Internal | dc-table-column _9  | 1          | Cases Dashboard |
| 000018   | dc-table-column _10 | 1          | Cases Dashboard |
And I click button with label: "Clear"
And I click on tab with label: "List View"
And I click on select all rows check box in section name: "List View"
And I see checkbox with name: "checkedRow3691" is selected
And I logout from application


  @DNBES-190
  Scenario: Case Dashboard - Search functionality on Altinn Accepted Timestamp in case dashboard
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Clear"
    And I enter value: "10/09/2020" to text field: "ALTINN_ACCEPTED_SEARCH_TO"
    And I click button with label: "Search"
    And I see text: "No Data Returned" in section: "Case Dashboard"
    And I click button with label: "Clear"
    And I enter value: "04/10/2021" to text field: "ALTINN_ACCEPTED_SEARCH_FROM"
    And I enter value: "01/02/2021" to text field: "ALTINN_ACCEPTED_SEARCH_TO"
    And I click button with label: "Search"
    And I see warning containing message: "Altinn Accepted Timestamp - Date To should be after Date From."
    And I click button with label: "Clear"
    And I click icon button with hint: "Altinn Accepted Timestamp From Calendar Control"
    And I click button with label: "Today"
    And I click icon button with hint: "Altinn Accepted Timestamp To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on tab with label: "List View"
    And I see value: "Altinn Accepted" in row: "1" in field with header: "Status" in section name: "Cases Dashboard"
    And I click button with label: "Clear"
    And I click icon button with hint: "Altinn Accepted Timestamp To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I see value: "Altinn Accepted" in row: "1" in field with header: "Status" in section name: "Cases Dashboard"
    And I click button with label: "Clear"
    And I click icon button with hint: "Altinn Accepted Timestamp From Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I see value: "Altinn Accepted" in row: "1" in field with header: "Status" in section name: "Cases Dashboard"
    And I logout from application


