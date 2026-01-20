#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-961 -Dheadless=false

@VMNRUPGRX-959
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-959] AML Suspicious Activity Investigations->12.7. Viewing AML Manual SAR Case Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Viewing AML Manual SAR Case Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "01/01/2016" to text field with Id: "VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM"
    And I click element by id: "Search"
    #And I click element by id: "checkedRow4041_listRow0"
    And I click on element with XPath: "//a[normalize-space(text())='New Case']"
       And I assert that I can see any element with the following texts
      | Name            |
      | Alternative Identifier |
      | Description        |
      | Type/Sub-Type      |
      | Organization Unit   |
      | Risk            |
      | Due Date        |
      | Product Code    |
      | Closure Code    |
      | Reporting Segment |
      | Reporting Location  |
      | Reporting Member of Staff |
      | Q6 Code                   |
      | Case Reason   |
      | RAG Status |
       | Type of SAR |
      | Glossary Code |
      | KYC Refresh |
      | Code C Applied |
    And I wait here for: "3" seconds
    And I click button with label: "Expand"
    And I assert that I can see any element with the following texts
      | Assigned To    |
      | Assigned By     |
      | QA Flag |
      | No of Customers  |
      | Linked to Minor Group |
      | Created On   |
      | Closed On    |
      | QA Outcome  |
      | No of Alerts |
      | Next Task Due |
      | Case Age      |
    And I assert that I can see any element with the following texts
      | Cancel |
      | Change Case Type |
      | Update Case Details |
    #-------stop -> step 4
    #And I enter value: "" to text field: "CASE_NAME"
    #And I click button with label: "Update Case Details"
    #And I assert that I can see any element with the following texts
    #  | CFG-10059 - There were validation errors, see below. CFG-10021 - Name is mandatory. |
    #And I enter value: "" to text field: "CASE_DESCRIPTION"
    #And I click button with label: "Update Case Details"
    #And I assert that I can see any element with the following texts
    #  | CFG-10059 - There were validation errors, see below. CFG-10021 - Description is mandatory. |
    #When I select value: "selected" from dropdown list with name: "CASE_RISK"
    #And I click button with label: "Update Case Details"
    #And I assert that I can see any element with the following texts
    #  | CFG-10059 - There were validation errors, see below. CFG-10021 - Risk is mandatory. |
    #And I select value: "" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    #And I click button with label: "Update Case Details"
    #And I assert that I can see any element with the following texts
    #  | CFG-10059 - There were validation errors, see below.CFG-10021 - Reporting Segment is mandatory. |
    #And  select value: "" from dropdown list with name: "DUE_DATE"
    #And I click button with label: "Update Case Details"
    #And I assert that I can see any element with the following texts
    #  | CFG-10059 - There were validation errors, see below. CFG-10021 - Due Date is mandatory. |
   # And I assert that all values in dropdown field "VMAML_CaseDetails_DAML__CASE_RISK" are among the following values
      #| 84 |
      #| 17 |
      #| 50 |
    #  | High |
    #  | Low |
    #  | Medium |
    And I assert that all values in dropdown field "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE" are among the following values
      | NPCC Non-Personal Credit Card" |
      | NPKMT Non-Personal Kapiti Money Transmission |
      | NPKO Non-Personal Kapiti Other |
      | NPL Non-Personal Loan |
      | NPMT Non-Personal Money Transmission |
      | NPO Non-Personal Other |
      | NPCC Non-Personal Credit Card |
      | NPS Non-Personal Savings |
      | PCC Personal Credit Card |
      | PFE Personal Financially Excluded |
      | PKMT Personal Kapiti Money Transmission ( currency accounts ) |
      | PKO Personal Kapiti Other |
      | PM Personal Mortgage |
      | PMT Personal Money Transmission |
      | PO Personal Other |
      | PS Personal Savings |
    And I logout

    Examples:
      | user            |
      | test_lpe_inv    |
      #| test_lpe_mgr    |
      #|test_lpe_risksymgr|
      #| test_lpe_snrinv |
      #| test_lpe_supr   |