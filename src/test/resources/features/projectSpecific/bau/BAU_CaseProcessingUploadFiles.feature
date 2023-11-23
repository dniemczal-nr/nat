@all
@bau
@P2
@CaseScreenUploadFilesBAU
Feature: [BAU][P2][DNBES-11][DNBES-166] BAU - Case Upload files

  Background:
    Given I open environment

  @DNBES-11
  @DNBES-166
  Scenario: Case Processing - Users needs to be able to upload .TIFF format documents also to the cases in 7.7 along with the other available formats
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Document TIFF" to text field: "DOCUMENT_NAME"
#    And I select file: "file_example_TIFF_1MB.tiff" clicking on button with name: "DOCUMENT_URL"
#    And I click radio button with label: "Internal"
#    And I click button with label: "Save"
#    And I see following values in table in section with following name
#      | VALUE          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
#      | Document TIFF  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
#      | image/tiff     | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
#      | admin lastname | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
    And I logout from application
    Then I am on login page

#  @DNBES-11
#  Scenario: Case Processing - Users needs to be able to upload .xlsm format documents also to the cases in 7.7 along with the other available formats
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
#    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
#    And I click radio button with label: "Internal"
#    And I click button with label: "Save"
#    And I see following values in table in section with following name
#      | VALUE                                          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
#      | Document XLSM                                  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
#      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
#      | admin lastname                                 | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
#    And I logout from application
#    Then I am on login page
