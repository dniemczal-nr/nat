#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2795" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2795
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-2795] - When changing Case Type, The Field should change according to case type selected, the fields Should not mirror in the Create Case wizard screen for the selected Type/Sub-Type ,but Risk field is not cleared out and is retained on Wizard screen.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that the Risk and other fields are cleared out when changing Case Type to DAML
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML"
    And I select date "5" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    And I click button with label: "Change Case Type"
    And I click button with label: "Continue"
    Then I do not see any value in fields:
      | field_name                |
      | CASE_RISK                 |
      | VM_AML_CASE_REASON        |
      | VM_AML_Q6_CODE            |
      | VM_AML_REPORTING_LOCATION |
      | VM_AML_REPORTING_SEGMENT  |
      | VM_AML_TYPE_OF_SAR        |
      | VM_AML_RAG_STATUS         |
      | VM_AML_REPORTING_MEMBER   |
    When I select date "-5" days from now for field: "VMAML__CreateCaseStep2_v32_DAML_1__VMAML__DueDate_Edit_v32_DAML_1"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_DAML_1__VM_AML_RAG_STATUS"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML_1__VMAML_Q6_Code_DAML_1"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML_1__VMAML_ReportingLocation_DAML_1"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML__CreateCaseStep2_v32_DAML_1__VMAML_ReportingMemberofStaff_DAML_1"
    And I click button with label: "Save"
    Then I should see message: "CFG-10051 - Due Date cannot be earlier than"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify that the Risk and other fields are cleared out when changing Case Type to Legal Order
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML"
    And I select date "5" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    And I click button with label: "Change Case Type"
    And I select value: "AML - Legal Order" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    Then I do not see any value in fields:
      | field_name                     |
      | CASE_RISK                      |
      | VM_AML_CASE_REASON             |
      | VM_AML_INVESTIGATING_AUTHORITY |
      | VM_AML_ORDER_TYPE              |
      | VM_AML_REPORTING_SEGMENT       |
      | VM_AML_CONTACT_NAME            |
      | VM_AML_CONTACT_NUMBER          |
      | VM_AML_LEGISLATION             |
      | VM_AML_DATE_OF_SERVICE         |
      | VM_AML_DISCLOSURE_LINKED       |
    When I select date "-5" days from now for field: "VMAML__CreateCaseStep2_v32_LO_1__VMAML__DueDate_Edit_v32_LO_1"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__VM_AML_ORDER_TYPE"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__VM_AML_LEGISLATION"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_LO_1__VM_AML_DISCLOSURE_LINKED"
    And I enter value: "NAT AB Testing" to text field with Id: "VMAML__CreateCaseStep2_v32_LO_1__VMAML_InvestigatingAuthority_LO_1"
    And I enter value: "NAT AB Testing" to text field with Id: "VMAML__CreateCaseStep2_v32_LO_1__VMAML_ContactName_LO_1"
    And I enter value: "012345678" to text field with Id: "VMAML__CreateCaseStep2_v32_LO_1__VMAML_ContactNumber_LO_1"
    And I select date "5" days from now for field: "VMAML__CreateCaseStep2_v32_LO_1__VMAML_DateOfService_LO_1"
    And I click button with label: "Save"
    Then I should see message: "CFG-10051 - Due Date cannot be earlier than"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify that the Risk and other fields are cleared out when changing Case Type to Manual SAR
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML"
    And I select date "5" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    And I click button with label: "Change Case Type"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    Then I do not see any value in fields:
      | field_name                |
      | CASE_RISK                 |
      | VM_AML_CASE_REASON        |
      | VM_AML_TYPE_OF_SAR        |
      | VM_AML_RAG_STATUS         |
      | VM_AML_REPORTING_SEGMENT  |
      | VM_AML_Q6_CODE            |
      | VM_AML_REPORTING_LOCATION |
      | VM_AML_REPORTING_MEMBER   |
    When I select date "-5" days from now for field: "VMAML__CaseChangeTypeStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR_2"
    And I select a random value from the dropdown with id "VMAML__CaseChangeTypeStep2_v32_SAR__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CaseChangeTypeStep2_v32_SAR__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML__CaseChangeTypeStep2_v32_SAR__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML__CaseChangeTypeStep2_v32_SAR__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML__CaseChangeTypeStep2_v32_SAR__VM_AML_RAG_STATUS"
    And I enter value: "NAT AB Testing" to text field with Id: "VMAML__CaseChangeTypeStep2_v32_SAR__VMAML_Q6_Code_SAR_2"
    And I enter value: "NAT AB Testing" to text field with Id: "VMAML__CaseChangeTypeStep2_v32_SAR__VMAML_ReportingMemberofStaff_SAR_2"
    And I enter value: "NAT AB Testing" to text field with Id: "VMAML__CaseChangeTypeStep2_v32_SAR__VMAML_ReportingLocation_SAR_2"
    And I click button with label: "Save"
    Then I should see message: "CFG-10051 - Due Date cannot be earlier than"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify that the Risk and other fields are cleared out when changing Case Type to Suspicious Activity
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML"
    And I select date "5" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    And I click button with label: "Change Case Type"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    Then I do not see any value in fields:
      | field_name         |
      | CASE_RISK          |
      | VM_AML_CASE_REASON |
    When I select date "-5" days from now for field: "VMAML__CreateCaseStep2_v32_SA_1__VMAML__DueDate_Edit_v32_SA_1"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SA_1__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SA_1__VM_AML_CASE_REASON"
    And I click button with label: "Save"
    Then I should see message: "CFG-10051 - Due Date cannot be earlier than"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify that the Risk and other fields are cleared out when changing Case Type to CDD - ODD
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseName_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseAlternativeIdentifier_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__CaseDescription_SpellCheck_Edit_v32_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingLocation_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_ReportingMemberofStaff_DAML"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_DAML__VMAML_Q6_Code_DAML"
    And I select date "5" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__CASE_RISK"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CLOSURE_CODE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_TYPE_OF_SAR"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_KYC_REFRESH"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_CODE_C"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_RAG_STATUS"
    And I click button with label: "Update Case Details"
    And I click button with label: "Change Case Type"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    Then I do not see any value in fields:
      | field_name              |
      | CASE_RISK               |
      | VM_AML_CASE_REASON      |
      | VM_CDD_SOURCE_OF_EXIT   |
      | VM_CDD_EXIT_REASON_CODE |
      | VM_CDD_TYPE_OF_EXIT     |
    When I select date "-5" days from now for field: "VMCDD_ChangeCaseTypeODDStep2__VMCDD_CreateCaseStep2_DueDate_1"
    And I select a random value from the dropdown with id "VMCDD_ChangeCaseTypeODDStep2__CASE_RISK"
    And I select a random value from the dropdown with id "VMCDD_ChangeCaseTypeODDStep2__VM_AML_CASE_REASON"
    And I select a random value from the dropdown with id "VMCDD_ChangeCaseTypeODDStep2__VM_CDD_SOURCE_OF_EXIT"
    And I select a random value from the dropdown with id "VMCDD_ChangeCaseTypeODDStep2__VM_CDD_EXIT_REASON_CODE"
    And I select a random value from the dropdown with id "VMCDD_ChangeCaseTypeODDStep2__VM_CDD_TYPE_OF_EXIT"
    And I click button with label: "Save"
    Then I should see message: "CFG-10051 - Due Date cannot be earlier than"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
