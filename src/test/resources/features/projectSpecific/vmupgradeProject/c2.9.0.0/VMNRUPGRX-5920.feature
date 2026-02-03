#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5920" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5920
@2.9_regression
@full_regression
@aml_regression

Feature: [VMNRUPGRX-5920] [NU-2791]Prod BV - Error when trying to update case name

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify functionality of updating case dates
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM (SELECT CUSTOMER_ID, COUNT(*) AS occurrence_count FROM CDD_CUSTOMER_SCORE_HISTORY GROUP BY CUSTOMER_ID HAVING COUNT(*) > 6 ) ch JOIN CUSTOMERS c ON c.CUSTOMER_ID = ch.CUSTOMER_ID ORDER BY ch.occurrence_count ASC |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMAML_SA_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase20']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVM_AML_DAML_SubjectCaseListAddCaseOneClick_CU355VMEIM_SubjectCaseListAddCase21']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVM_AML_LO_SubjectCaseListAddCaseOneClick_CU355VMEIM_SubjectCaseListAddCase22']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVM_AML_SAR_SubjectCaseListAddCaseOneClick_CU355VMEIM_SubjectCaseListAddCase23']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I hover over element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMEIM_SubjectCaseListAddCase2']" and click element using xpath: "//*[@id='VMEIM_CustAccountCasesPersonalVMCDD_SubjectCaseListAddCaseOneClickVMEIM_SubjectCaseListAddCase30']"
    And I click on element with XPath: "//a[@title='[Alt+B] Back']"
    And I filter results by "Type/Sub-Type" column with "AML - Legal Order" value
    And I select the first available case on All Cases Page
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_ORDER_TYPE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_LEGISLATION"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_DISCLOSURE_LINKED"
    And I click button with label: "Update Case Details"
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I filter results by "Type / Sub-Type" column with "AML - Suspicious Activity" value
    And I select the first available case on All Cases Page
    And I click button with label: "Update Case Details"
    And I enter value: "rr" to text field with Id: "VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10023 - Due Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    When I click on element with XPath: "//*[@id='VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA']"
    And I select date "2" days from now for field: "VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Update Case Details"
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I filter results by "Type / Sub-Type" column with "AML - Legal Order" value
    And I select the first available case on All Cases Page
    And I enter value: "rr" to text field with Id: "VMAML_CaseDetails_LO__VMAML__DueDate_Edit_v32_LO"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10023 - Due Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    When I click on element with XPath: "//*[@id='VMAML_CaseDetails_LO__VMAML__DueDate_Edit_v32_LO']"
    And I select date "2" days from now for field: "VMAML_CaseDetails_LO__VMAML__DueDate_Edit_v32_LO"
    And I click button with label: "Update Case Details"
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I filter results by "Type / Sub-Type" column with "AML - DAML" value
    And I select the first available case on All Cases Page
    And I select a random value from the dropdown with id "VMAML_CaseDetails_DAML__VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Update Case Details"
    And I enter value: "rr" to text field with Id: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10023 - Due Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    When I click on element with XPath: "//*[@id='VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML']"
    And I select date "2" days from now for field: "VMAML_CaseDetails_DAML__VMAML__DueDate_Edit_v32_DAML"
    And I click button with label: "Update Case Details"
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I filter results by "Type / Sub-Type" column with "AML - Manual SAR" value
    And I select the first available case on All Cases Page
    And I select a random value from the dropdown with id "VMAML_CaseDetails_SAR__VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Update Case Details"
    And I enter value: "rr" to text field with Id: "VMAML_CaseDetails_SAR__VMAML__DueDate_Edit_v32_SAR"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10023 - Due Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    When I click on element with XPath: "//*[@id='VMAML_CaseDetails_SAR__VMAML__DueDate_Edit_v32_SAR']"
    And I select date "2" days from now for field: "VMAML_CaseDetails_SAR__VMAML__DueDate_Edit_v32_SAR"
    And I click button with label: "Update Case Details"
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I filter results by "Type / Sub-Type" column with "CDD - ODD" value
    And I select the first available case on All Cases Page
    And I enter value: "rr" to text field with Id: "VMCDD_CaseDetails__VMEIM_CaseSummary_DueDate"
    And I enter value: "rr" to text field with Id: "VMCDD_CaseDetails__VMCDD_DATE_ISSUED_BY_NETWORK"
    And I enter value: "rr" to text field with Id: "VMCDD_CaseDetails__VMCDD_RELATIONSHIP_CLOSED"
    And I enter value: "rr" to text field with Id: "VMCDD_CaseDetails__VMCDD_Date_Of_Instruction"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10023 - Due Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    And I should see message: "CFG-10023 - Date Issued by Network must be a valid date. Date format must be 'dd/MM/yyyy'."
    And I should see message: "CFG-10023 - Relationship Closed Date must be a valid date. Date format must be 'dd/MM/yyyy'."
    And I should see message: "CFG-10023 - Date of Instruction must be a valid date. Date format must be 'dd/MM/yyyy'."
    When I click on element with XPath: "//*[@id='VMCDD_CaseDetails__VMEIM_CaseSummary_DueDate']"
    And I select date "2" days from now for field: "VMCDD_CaseDetails__VMEIM_CaseSummary_DueDate"
    And I click on element with XPath: "//*[@id='VMCDD_CaseDetails__VMCDD_DATE_ISSUED_BY_NETWORK']"
    And I select date "2" days from now for field: "VMCDD_CaseDetails__VMCDD_DATE_ISSUED_BY_NETWORK"
    And I click on element with XPath: "//*[@id='VMCDD_CaseDetails__VMCDD_RELATIONSHIP_CLOSED']"
    And I select date "2" days from now for field: "VMCDD_CaseDetails__VMCDD_RELATIONSHIP_CLOSED"
    And I click on element with XPath: "//*[@id='VMCDD_CaseDetails__VMCDD_Date_Of_Instruction']"
    And I select date "2" days from now for field: "VMCDD_CaseDetails__VMCDD_Date_Of_Instruction"
    And I click button with label: "Update Case Details"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |



