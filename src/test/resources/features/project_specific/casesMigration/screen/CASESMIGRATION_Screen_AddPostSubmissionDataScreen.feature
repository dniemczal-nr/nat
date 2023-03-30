@all
@common
@P2
@CM_AddPostSubmissionDataScreen
Feature: [CASESMIGRATION][P2] Screen - Add Post Submission Data screen - the current list of Decision Okokrim should be displayed

  Background:
    Given I open environment

    # wait for DNBPLATMIG-4603 to be in QA

  @DNBPLATMIG-4424_1
  Scenario Outline: [AC S12] Add Post Submission Data screen - the current list of Decision Okokrim should be displayed - Maintain Legal Altinn Values Page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Altinn->Legal Values" to call screen
    And I see page with title: "Maintain Legal Altinn Values"
    And I select value: "<altinnValue>" from dropdown list with name: "FILTER_ENTRY_TYPE"
    And I select value: "Yes" from dropdown list with name: "FILTER_ACTIVE"
    And I click button with label: "Submit"
    Then I see following columns in section
      | COLUMN NAME      | SECTION NAME |
      | Entry Type       | Result       |
      | Code             | Result       |
      | Description      | Result       |
      | Active           | Result       |
      | Entry Type Group | Result       |
    And I see following values in dropdown field
      | VALUE         | DROPDOWN FIELD NAME |
      | <altinnValue> | ENTER_ENTRY_TYPE    |
      | Yes           | ENTER_ACTIVE        |
    And I enter random value to text field: "ENTER_CODE"
    And I enter following values in text fields
      | VALUE         | FIELD NAME        |
      | <description> | ENTER_DESCRIPTION |
    And I click button with label: "Save"
    And I see element with label: "<description>"
    And I see element with label: "<altinnValue>"
    And I do not see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I logout from application

    Examples:
      | altinnValue      | description    |
      | Decision Økokrim | Test new value |

  @DNBPLATMIG-4424_2
  Scenario Outline: [AC S12] Add Post Submission Data screen - the current list of Decision Okokrim should be displayed - Add Post Submission Data
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I go to Case with name: "(H)%" and status: "Altinn Accepted"
    And I click on tab with label: "Add"
    And I click button with label: "Post Submission Data"
    Then I see page with title: "Enter Post Submission Data"
    When I enter value: "<value>" to text field: "PS_CASE_NO_OKO"
    And I select value: "<description>" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    And I click on tab with part of label: "Post Submission Data"
    Then I see following values in table
      | VALUE          | FIELD NAME                                        | ROW NUMBER | SECTION NAME         |
      | <value>        | cell_H_DNB_ALT_FullList_AltinnCaseReferenceStatic | 1          | Post Submission Data |
      | <description>  | cell_H_DNB_ALT_FullList_AltinnDecisionStatic      | 1          | Post Submission Data |
      | aml controller | cell_H_DNB_PostSubmission_AuditLog_PerformedBy    | 1          | Post Submission Data |
    When I click on tab with label: "Audit logs"
    # TO DO in S13
    And I run test for following jira stories: "DNBPLATMIG-4603"
    Then I see following values in table
      | VALUE                | FIELD NAME                                 | ROW NUMBER | SECTION NAME |
      | Post Submission Data | cell_H_ALTINN_field_actionDescription_DNB  | 1          | Audit logs   |
      | aml controller       | cell_H_ALTINN_field_performedBy_n_text_DNB | 1          | Audit logs   |
      | Altinn Accepted      | cell_H_ALTINN_field_statusName_n_text_DNB  | 1          | Audit logs   |
    And I clear step specific jiras
    Then I see part of value: "<value>" in field: "<commentFieldName>" in row: "1" in section: "Audit logs"
    Then I see part of value: "<description>" in field: "<commentFieldName>" in row: "1" in section: "Audit logs"
    And I logout from application

    Examples:
      | description    | commentFieldName                       | value   |
      | Test new value | cell_H_ALTINN_field_comment_n_memo_DNB | Test123 |