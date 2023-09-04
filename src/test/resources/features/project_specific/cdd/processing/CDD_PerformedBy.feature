@all
@cdd_odd
@P2
@CDD_PerformedBy
Feature: [CDD][P2][DNBPLATMIG-2418][DNBPLATMIG-3125][DNBPLATMIG-3279][DNBPLATMIG-3126][DNBPLATMIG-3303] Processing - Performed By

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2418
  @DNBPLATMIG-3125
  @DNBPLATMIG-3279
  @DNBPLATMIG-3126
  @DNBPLATMIG-3303
  Scenario: [AC S1][AC S3] Performed by in the score history should hold the right user name
    When I go to Customer with id: "0101070010B"
    And I click element with label: "CDD Risk"
    And I run test for following jira stories: "DNBPLATMIG-1865"
    Then I see value: "View" in field: "cell_DNB_XML_Report" in row: "1" in section name: "Customer CDD Risk History"
    When I clear step specific jiras
    And I run rescore on current customer
    And I run test for following jira stories: "DNBPLATMIG-2962"
    Then I see element with label: "Warning: A new score will be calculated one minute after you click the submit button."
    And I see value: "Warning: A new score will be calculated 20 seconds after you click the submit button." in field: "WARNING_1"
    When I clear step specific jiras
    And I enter value: "New Rescore" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE          | FIELD NAME           | ROW NUMBER | SECTION NAME              |
      | New Rescore    | cell_CDD_Comment     | 1          | Customer CDD Risk History |
      | admin lastname | cell_CDD_PerformedBy | 1          | Customer CDD Risk History |
    When I logout from application
    And I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Customer with id: "0101070010B"
    And I click element with label: "CDD Risk"
    And I run test for following jira stories: "DNBPLATMIG-2752,DNBPLATMIG-3125"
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
    When I run test for following jira stories: "DNBPLATMIG-3126"
    And I click element with label: "Audit Log"
    Then I see at least: "1" rows in section name: "Audit Log"
    When I clear step specific jiras
    And I select value: "Rescore Customer" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I enter value: "Aml Investigator" to text field: "PERFORMED_BY_SUBJECT"
    And I run test for following jira stories: "DNBPLATMIG-3279"
    And I select performed current date from
    And I select performed current date to
    And I store value in field: "ACTION_DATE_SUBJECT_TO"
    And I click button with label: "Search"
    Then I see value: "Aml Investigator" in cell: "4" in row: "1" in section id: "EIM_CustHistoryAuditLogMatchingList"
    And I see value: "[ACTION_DATE_SUBJECT_TO]" in field: "cell_EIM_CustHistoryAuditLogMatchingList_actionDate" in row: "1" in section: "outerSectionEIM_CustHistoryAuditLogMatchingList"
    When I click button with label: "Clear"
    And I select value: "Rescore Customer" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I enter value: "admin lastname" to text field: "PERFORMED_BY_SUBJECT"
    And I click button with label: "Search"
    Then I see value: "admin lastname" in cell: "4" in row: "1" in section id: "EIM_CustHistoryAuditLogMatchingList"
    When I logout from application
    And I clear step specific jiras
    And I enter value: "New Rescore" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE          | FIELD NAME           | ROW NUMBER | SECTION NAME              |
      | New Rescore    | cell_CDD_Comment     | 1          | Customer CDD Risk History |
      | admin lastname | cell_CDD_PerformedBy | 1          | Customer CDD Risk History |
    When I logout from application
    And I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Customer with id: "0101070010B"
    And I click element with label: "CDD Risk"
    And I run test for following jira stories: "DNBPLATMIG-2752,DNBPLATMIG-3125"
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
    When I run test for following jira stories: "DNBPLATMIG-3126"
    And I click element with label: "Audit Log"
    Then I see at least: "1" rows in section name: "Audit Log"
    When I clear step specific jiras
    And I select value: "Rescore Customer" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I enter value: "Aml Investigator" to text field: "PERFORMED_BY_SUBJECT"
    And I run test for following jira stories: "DNBPLATMIG-3279"
    And I select performed current date from
    And I select performed current date to
    And I store value in field: "ACTION_DATE_SUBJECT_TO"
    And I click button with label: "Search"
    Then I see value: "Aml Investigator" in cell: "4" in row: "1" in section id: "EIM_CustHistoryAuditLogMatchingList"
    And I see value: "[ACTION_DATE_SUBJECT_TO]" in field: "cell_EIM_CustHistoryAuditLogMatchingList_actionDate" in row: "1" in section: "outerSectionEIM_CustHistoryAuditLogMatchingList"
    When I click button with label: "Clear"
    And I select value: "Rescore Customer" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I enter value: "admin lastname" to text field: "PERFORMED_BY_SUBJECT"
    And I click button with label: "Search"
    Then I see value: "admin lastname" in cell: "4" in row: "1" in section id: "EIM_CustHistoryAuditLogMatchingList"
    And I logout from application
