@all
@common
@P2
@CM_CannotDeleteInternalDocuments
Feature: [CASESMIGRATION][P2] Workflow - Cannot delete internal documents uploaded on migrated cases

  Background:
    Given I open environment

  @DNBPLATMIG-4551
    @DNBPLATMIG-4551_1
  Scenario Outline: [AC S12] Cannot delete internal documents uploaded on migrated cases - Status: Altinn Accepted
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Case with name: "<caseName>" and status: "Altinn Accepted"
    Then I see page with title: "Case Details"
    When I click on tab with part of label: "Documents"
    Then I do not see any element with id: "<deleteElementID>"
    When I click on tab with part of label: "Add"
    And I click button with label: "Internal Document"
    Then I see page with title: "Add Attachment"
    And I enter value: "MyFile" to text field: "DOCUMENT_NAME"
    When I select file: "<fileName>" clicking on button with name: "DOCUMENT_URL"
    And I click button with label: "Save"
    Then I see page with title: "Case Details"
    When I click on tab with part of label: "Documents"
    Then I see any element with id: "<deleteElementID>"
    When I click element by id: "<deleteElementID>"
    Then I do not see certain value: "<fileName>" in column name: "File name" in section: "Documents"
    When I click on tab with part of label: "Audit logs"
    Then I see following values in table
      | VALUE                    | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Delete Internal Document | actionDescription | 1          | Audit logs   |
      | Add Internal Document    | actionDescription | 2          | Audit logs   |
    And I logout from application


    Examples:
      | user  | password | caseName          | fileName | deleteElementID                                                                                                                    |
      | admin | password | (H) Haavi, Emilie | test.txt | imgH_ALTINN_section_Details_LST_Documents_DNB__H_ALTINN_field_Docs_CLst_Delete_DNB__H_ALTINN_section_Details_LST_Documents_DNBrow0 |


  @DNBPLATMIG-4551_2
  Scenario Outline: [AC S12] Cannot delete internal documents uploaded on migrated cases - Status: Closed (Not Altinn)
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Case with name: "<caseName>" and status: "Closed"
    Then I see page with title: "Case Details"
    When I click on tab with part of label: "Documents"
    Then I do not see any element with id: "<deleteElementID>"
    When I click icon button with hint: "Add Internal Document"
    Then I see page with title: "Add Attachment"
    And I enter value: "MyFile" to text field: "DOCUMENT_NAME"
    When I select file: "<fileName>" clicking on button with name: "DOCUMENT_URL"
    And I click button with label: "Save"
    Then I see page with title: "Case Details"
    When I click on tab with part of label: "Documents"
    Then I see any element with id: "<deleteElementID>"
    When I click element by id: "<deleteElementID>"
    Then I do not see certain value: "<fileName>" in column name: "Document Name" in section: "Documents"
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                    | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Delete Internal Document | actionDescription | 1          | Audit Log    |
      | Add Internal Document    | actionDescription | 2          | Audit Log    |
    And I logout from application


    Examples:
      | user  | password | caseName        | fileName | deleteElementID                                                                                                         |
      | admin | password | (H) CASE_LF_002 | test.txt | imgH_CASES_section_Details_Documents_DNB__H_CASES_field_Documents_Delete_DNB__H_CASES_section_Details_Documents_DNBrow2 |