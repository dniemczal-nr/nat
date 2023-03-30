@ignore
@common
@P2
@CaseDocEmployeeBAU
Feature: [BAU][P2] CaseDoc_Employee-DNB

  Background:
    Given I open environment

#  @DNBES-219
#  Scenario: CaseDoc_Employee-DNB - Need an extra permission so that some people with AML Controllers, read access on cases can upload a document / and delete this particular document.
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
#    And I select menu option: "Administration->Authentication->Users" to call screen
#    And I enter value: "dnb_norwegian_aml_controller" to filter field: "Login"
#    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
#    And I click element with label: "Groups"
#    And I select values: "Prg-NR_Norway_Eiendom_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_PM_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_SME_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_LC_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Livsforsikring_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Markets_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Naeringseiendom_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_PB_ReadOnly_CaseDoc_Employee-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    And I logout from application
#    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    And I go to Case with id: "[CASE_NAME]"
##    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
##    And I click icon button with hint: "Attach File"
##    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
##    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
##    And I see value: "Internal" in field: "DOCUMENT_SUBTYPE_NAME"
##    And I click button with label: "Save"
##    And I see following values in table in section with following name
##      | VALUE                                          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
##      | Document XLSM                                  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | admin lastname                                 | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
#    And I logout from application


#  @DNBES-243
#  Scenario: CaseDoc_Employee-DNB - Observations; Need to implement for domain other as well similar to Norway
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
#    And I select menu option: "Administration->Authentication->Users" to call screen
#    And I enter value: "dnb_norwegian_aml_controller" to filter field: "Login"
#    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
#    And I click element with label: "Groups"
#    And I select values: "Prg-NR_Norway_AssetManagement_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Eiendom_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_PM_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_SME_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_LC_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Livsforsikring_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Markets_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Naeringseiendom_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_PB_ReadOnly_CaseDoc-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    And I logout from application
#    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    And I go to Case with id: "[CASE_NAME]"
##    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
##    And I click icon button with hint: "Attach File"
##    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
##    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
##    And I see value: "Internal" in field: "DOCUMENT_SUBTYPE_NAME"
##    And I click button with label: "Save"
##    And I see following values in table in section with following name
##      | VALUE                                          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
##      | Document XLSM                                  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | admin lastname                                 | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
##    And I see success containing message: "Workflow action completed."
##    And I see no rows in section name: "Attached Files"
#    And I logout from application

#  @DNBES-219
#  Scenario: CaseDoc_Employee-DNB - Need an extra permission so that some people with AML Controllers, read access on cases can upload a dokument / and delete this perticular document.
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
##    And I select menu option: "Administration->Authentication->Users" to call screen
##    And I enter value: "dnb_norwegian_aml_controller" to filter field: "Login"
##    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
##    And I click element with label: "Groups"
##    And I select values: "Prg-NR_Norway_Eiendom_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_PM_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_SME_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_LC_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Livsforsikring_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Markets_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_Naeringseiendom_ReadOnly_CaseDoc_Employee-DNB|Prg-NR_Norway_PB_ReadOnly_CaseDoc_Employee-DNB" from multi-choice list with name: "LIST_FROM"
##    And I click button to move from left to right
##    And I click button with label: "Save"
#    And I logout from application
#    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    And I go to Case with id: "[CASE_NAME]"
##    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
##    And I click icon button with hint: "Attach File"
##    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
##    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
##    And I see value: "Internal" in field: "DOCUMENT_SUBTYPE_NAME"
##    And I click button with label: "Save"
##    And I see following values in table in section with following name
##      | VALUE                                          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
##      | Document XLSM                                  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | admin lastname                                 | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
#    And I logout from application
#
#  @DNBES-243
#  Scenario: CaseDoc_Employee-DNB - Observations; Need to implement for domain other as well similar to Norway
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
##    And I select menu option: "Administration->Authentication->Users" to call screen
##    And I enter value: "dnb_norwegian_aml_controller" to filter field: "Login"
##    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
##    And I click element with label: "Groups"
##    And I select values: "Prg-NR_Norway_AssetManagement_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Eiendom_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_PM_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_SME_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_LC_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Livsforsikring_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Markets_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_Naeringseiendom_ReadOnly_CaseDoc-DNB|Prg-NR_Norway_PB_ReadOnly_CaseDoc-DNB" from multi-choice list with name: "LIST_FROM"
##    And I click button to move from left to right
##    And I click button with label: "Save"
#    And I logout from application
#    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    And I go to Case with id: "[CASE_NAME]"
##    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
##    And I click icon button with hint: "Attach File"
##    And I enter value: "Document XLSM" to text field: "DOCUMENT_NAME"
##    And I select file: "sample.xlsm" clicking on button with name: "DOCUMENT_URL"
##    And I see value: "Internal" in field: "DOCUMENT_SUBTYPE_NAME"
##    And I click button with label: "Save"
##    And I see following values in table in section with following name
##      | VALUE                                          | FIELD NAME                                 | ROW NUMBER | SECTION NAME   |
##      | Document XLSM                                  | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | application/vnd.ms-excel.sheet.macroEnabled.12 | cell_DNB_AML_CaseAttachedFile_DocumentName | 1          | Attached Files |
##      | admin lastname                                 | cell_DNB_AML_CaseAttachedFile_AttachedBy   | 1          | Attached Files |
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
##    And I click icon button with hint: "Delete Attachment", in row: "1" in field "cell_DNB_AML_CaseAttachedFile_Delete" in section name: "Attached Files"
##    And I see success containing message: "Workflow action completed."
##    And I see no rows in section name: "Attached Files"
#    And I logout from application

