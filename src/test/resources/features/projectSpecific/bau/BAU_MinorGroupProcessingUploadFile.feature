@ignore
#@bau
@P2
@MinorGroupProcessingBAU
Feature: [BAU][P2][DNBES-186] BAU - Minor Group Upload files

  Background:
    Given I open environment

  @DNBES-186
  Scenario: Minor Group Processing - Add documents to minor group
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "Test Minor Group" to text field: "NAME"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT"
    And I click button with label: "Save"
#    And I click on link with text: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Document TIFF" to text field: "DOCUMENT_NAME"
#    And I select file: "file_example_TIFF_1MB.tiff" clicking on button with name: "DOCUMENT_URL"
#    And I click radio button with label: "Internal"
#    And I click button with label: "Save"
#    And I see success containing message: "Workflow action completed."
#    And I see following values in table in section with following name
#      | VALUE          | FIELD NAME                                   | ROW NUMBER | SECTION NAME   |
#      | Document TIFF  | cell_DNB_MinorGroupAttachedFile_DocumentName | 1          | Attached Files |
#      | image/tiff     | cell_DNB_MinorGroupAttachedFile_FileType     | 1          | Attached Files |
#      | admin lastname | cell_DNB_MinorGroupAttachedFile_AttachedBy   | 1          | Attached Files |
#    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_MinorGroupAttachedFile_Delete" in section name: "Attached Files"
#    And I see success containing message: "Workflow action completed."
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see Minor Group status: "Closed"
#    And I click on link with text: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
#    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
#    And I click radio button with label: "Internal"
#    And I click button with label: "Save"
#    And I see success containing message: "Workflow action completed."
#    And I see following values in table in section with following name
#      | VALUE                                          | FIELD NAME                                   | ROW NUMBER | SECTION NAME   |
#      | Document XLSM                                  | cell_DNB_MinorGroupAttachedFile_DocumentName | 1          | Attached Files |
#      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_MinorGroupAttachedFile_FileType     | 1          | Attached Files |
#      | admin lastname                                 | cell_DNB_MinorGroupAttachedFile_AttachedBy   | 1          | Attached Files |
#    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_MinorGroupAttachedFile_Delete" in section name: "Attached Files"
#    And I see success containing message: "Workflow action completed."
    And I logout from application
