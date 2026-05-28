#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-947 -Dheadless=false

@VMNRUPGRX-947
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-947] 12.AML Suspicious Activity Investigations->12.10 Creating DAML Case Details (one click)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if 12.AML Suspicious Activity Investigations->12.10 Creating DAML Case Details (one click) is working correctly
    When I log into NetReveal as "<user>"
    And I wait here for: "5" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    #Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab                           |
      | VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML                   |
      | VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML |
      | VMAML_CaseDetails_DAML__CASE_RISK                                       |
      | VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML                    |
      | VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML  |
      | VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE                             |
      | VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT                        |
      | VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML                    |
      | VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE                             |
      | VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML               |
      | VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML                              |
      | VMAML_CaseDetails_DAML__VM_AML_CASE_REASON                              |
      | VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR                              |
      | VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS                               |
      | VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH                              |
      | VMAML_CaseDetails_DAML__VM_AML_CODE_C                                   |
      | VMAML_CaseDetails_DAMLAML__CaseSummary_Cancel_v32_110                   |
      | VMAML_CaseDetails_DAMLAML__CaseSummary_ChangeCaseType_v32_120           |
      | VMAML_CaseDetails_DAMLAML__CaseSummary_Update_v32_110                   |
    And I assert that value at "//*[@id='sectionContent-section3878']/form/table/tbody/tr[3]/td[1]/span[2]/span" equals "AML - DAML"
    And I assert that value at "//*[@id='sectionContent-section3878']/form/table/tbody/tr[3]/td[2]/span[2]" equals "Group"
    And I assert that value at "//*[@id='sectionContent-section3878']/form/table/tbody/tr[13]/td[2]/span[1]/label" equals "Case Age"
    And I assert that value at "//*[@id='sectionContent-section3878']/form/table/tbody/tr[10]/td[2]/span[1]/label" equals "Glossary Code"
    And I assert that value at "//*[@id='sectionContent-section3878']/form/table/tbody/tr[12]/td[2]/span[1]/label" equals "Next Task Due"
    And I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_DAML" is expanded
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[1]/label" equals "Assigned To"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[1]/label" equals "Assigned By"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[2]/span[1]/label" equals "Created On"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[2]/span[1]/label" equals "Closed On"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[3]/td[2]/span[1]/label" equals "QA Outcome"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[3]/td[1]/span[1]/label" equals "QA Flag"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[4]/td[1]/span[1]/label" equals "No of Customers"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[4]/td[2]/span[1]/label" equals "No of Alerts"
    And I assert that value at "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[5]/td[1]/span[1]/label" equals "Linked to Minor Group"
    #Editable fields
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML']" is editable
    And I assert that field with xpath: "//*[@id='sectionContent-section3878']/form/table/tbody/tr[3]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='sectionContent-section3878']/form/table/tbody/tr[3]/td[2]/span[2]" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__CASE_RISK']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML']" is editable
    #case age
    And I assert that field with xpath: "//*[@id='sectionContent-section3878']/form/table/tbody/tr[13]/td[2]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML']" is editable
    And I assert that field with xpath: "//*[@id='sectionContent-section3878']/form/table/tbody/tr[10]/td[2]/span[1]/label" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_CASE_REASON']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH']" is editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VM_AML_CODE_C']" is editable
    And I assert that field with xpath: "//*[@id='sectionContent-section3878']/form/table/tbody/tr[12]/td[2]/span[1]/label" is not editable
    #case management
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[3]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[4]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[5]/td[1]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[1]/td[2]/span[2]/span" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[2]/td[2]/span[1]/label" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[3]/td[2]/span[1]/label" is not editable
    And I assert that field with xpath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__CaseDetails_CaseManagement_RO_v32_DAML']/table/tbody/tr[4]/td[2]/span[2]/span" is not editable
    #5 dropdowns
    When I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I enter date value with offset 10 days to text field with id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttestte54321" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttes54321" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttes54321" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I click button with label: "Update Case Details"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML" equals: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttestte54321"
    And I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML" equals: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttes54321"
    And I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML" equals: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttes54321"
    #7
    When I enter value: "test test is the s" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I click button with label: "Update Case Details"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML" equals: "test test is the s"
    When I enter value: "A while back I needed to count the amountA while back I needed to count the amountA while back I needed to count the amount" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I click button with label: "Update Case Details"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML" equals: "A while back I needed to count the amountA while back I needed to count the amountA while back I nee"
    When I enter value: "A" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I click button with label: "Update Case Details"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML" equals: "A"
    When I enter value: "" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I click button with label: "Update Case Details"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML" equals: ""
    #8
    When I enter value: "tz-testing-update" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "tz-testing-update-desc" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter date value with offset 10 days to text field with id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Change Case Type"
    Then I assert that I can see any element with the following ids
      | EIM_ChangeCseTypetab                                   |
      | EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase |
      | EIM_ChangeCseType__DOMAIN_ID                           |
      | EIM_ChangeCseType__EIM_ChangeTypeAlternateIdentifier   |
      | EIM_ChangeCseType__ORGANIZATION_UNIT                   |
    When I click button with label: "Cancel"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
    When I enter date value with offset 10 days to text field with id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter date value with offset -10 days to text field with id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #10 mandatory fields
    And I assert that field with id "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML" is mandatory
    And I assert that field with id "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML" is mandatory
    And I assert that field with id "VMAML_CaseDetails_DAML__CASE_RISK" is mandatory
    And I assert that field with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT" is mandatory
    And I assert that field with id "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML" is mandatory
    When I enter value: "test-tz" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "test-tz-desc" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I enter date value with offset 10 days to text field with id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Cancel"
    Then I assert that value in the element with id "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML" equals: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttestte54321"
    When I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user               |
      | test_lpe_inv       |
