@all
@common
@P2
@CDD_PerformedBy
Feature: [CDD][P2] Processing - Performed By

  Background:
    Given I open environment

  @DNBPLATMIG-2418
  Scenario: Performed by in the score history should hold the right user name
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "10701050000"
    And I click on tab with label: "CDD Risk"
    When I run test for following jira stories: "DNBPLATMIG-1865"
    And I see value: "View" in row: "1" in field with header: "RT XML Report" in section name: "Customer CDD Risk History"
    And I clear step specific jiras
    And I click button with label: "Rescore"
    When I run test for following jira stories: "DNBPLATMIG-2962"
    And I see element with label: "Warning: A new score will be calculated one minute after you click the submit button."
    And I clear step specific jiras
    And I enter value: "New Rescore" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE          | FIELD NAME           | ROW NUMBER | SECTION NAME              |
      | New Rescore    | cell_CDD_Comment     | 1          | Customer CDD Risk History |
      | admin lastname | cell_CDD_PerformedBy | 1          | Customer CDD Risk History |
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Customer with id: "10701050000"
    And I click on tab with label: "CDD Risk"
    When I run test for following jira stories: "DNBPLATMIG-2752"
    And I check override risk level column
    And I clear step specific jiras
    And I click button with label: "Rescore"
    And I enter value: "New Rescore 2" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE            | FIELD NAME           | ROW NUMBER | SECTION NAME              |
      | New Rescore 2    | cell_CDD_Comment     | 1          | Customer CDD Risk History |
      | Aml Investigator | cell_CDD_PerformedBy | 1          | Customer CDD Risk History |
    And I click on tab with label: "Audit Log"
    And I select value: "Rescore Customer" from dropdown list with name: "ACTION_ID"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE            | FIELD NAME                                           | ROW NUMBER | SECTION NAME |
      | Aml Investigator | cell_EIM_CustHistoryAuditLogMatchingList_performedBy | 1          | Audit Log    |
      | admin lastname   | cell_EIM_CustHistoryAuditLogMatchingList_performedBy | 1          | Audit Log    |
    And I logout from application
