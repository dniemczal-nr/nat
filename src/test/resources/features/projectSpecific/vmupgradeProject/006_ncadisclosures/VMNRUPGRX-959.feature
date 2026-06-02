#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa29 -Dcucumber.filter.tags=@VMNRUPGRX-959 -Dheadless=false

@VMNRUPGRX-959
@ncadisclosures_regression
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-959] AML Suspicious Activity Investigations->12.7. Viewing AML Manual SAR Case Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Viewing AML Manual SAR Case Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click element by id: "VMEIM_SearchOtherAttributes"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "01/01/2016" to text field with Id: "VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM"
    And I click element by id: "Search"
    And I click on element with XPath: "//a[normalize-space(text())='New Case']"
    And I wait for end of the processing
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
    And I wait for end of the processing
    And I click element by id: "VMAML_CaseDetails_SAR__VMAML__CaseName_Edit_v32_SAR"
    And I enter value: "" to text field with Id: "VMAML_CaseDetails_SAR__VMAML__CaseName_Edit_v32_SAR"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10021 - Name is mandatory."
    And I click button with label: "Cancel"
    And I click element by id: "VMAML_CaseDetails_SAR__VMAML__CaseDescription_SpellCheck_Edit_v32_SAR"
    And I enter value: "" to text field with Id: "VMAML_CaseDetails_SAR__VMAML__CaseDescription_SpellCheck_Edit_v32_SAR"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10021 - Description is mandatory."
    And I click button with label: "Cancel"
    And I click element by id: "VMAML_CaseDetails_SAR__VM_AML_REPORTING_SEGMENT"
    And I select first value from dropdown list with id: "VMAML_CaseDetails_SAR__VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10021 - Reporting Segment is mandatory."
    And I click button with label: "Cancel"
    And I select first value from dropdown list with id: "VMAML_CaseDetails_SAR__CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10021 - Risk is mandatory."
    And I click button with label: "Cancel"
    And I assert that field with id "VMAML_CaseDetails_SAR__VMAML__DueDate_Edit_v32_SAR" is mandatory
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__CASE_RISK" are among the following values
      | High |
      | Low |
      | Medium |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_PRODUCT_CODE" are among the following values
      | #NPCC Non-Personal Credit Card |
      | #NPKMT Non-Personal Kapiti Money Transmission |
      | #NPKO Non-Personal Kapiti Other |
      | #NPL Non-Personal Loan |
      | #NPMT Non-Personal Money Transmission |
      | #NPO Non-Personal Other |
      | #NPCC Non-Personal Credit Card |
      | #NPS Non-Personal Savings |
      | #PCC Personal Credit Card |
      | #PFE Personal Financially Excluded |
      | #PKMT Personal Kapiti Money Transmission ( currency accounts ) |
      | #PKO Personal Kapiti Other |
      | #PL Personal Loan          |
      | #PM Personal Mortgage |
      | #PMT Personal Money Transmission |
      | #PO Personal Other |
      | #PS Personal Savings |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_CLOSURE_CODE" are among the following values
    | #S1 No suspicions regarding the source of funds or the activity on the account |
    | #S2 One off unusual event |
    | #S3 Transaction/s not consistent with the expectations of the product use however no suspicions on SoF or the activity |
    | #S4 Law Enforcement investigation already in progress |
    | #S5 Service charge avoidance |
    | #S6 Activity consistent with the customer profile / anticipated use of account |
    | #S7 Disclosure submitted in the previous 90 days - no update required |
    | #S8 Service charge avoidance via Post Office channel |
    | #S10 Activity already reported via AML alert |
    | #S11 Defensive reporting |
    | #S13 Invalid SAR report |
    | #S14 Early repayment charge avoidance |
    | #S15 Activity driven by promotional rates |
    | #S16 Subsequent investigation removed need for disclosure |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_REPORTING_SEGMENT" are among the following values
     | Commercial Business |
     | Corporate Business |
     | Customer Support |
     | Digital |
     | Financial Crime Ops |
     | Financial Crime Risk |
     | Fraud |
     | HR |
     | Internal Audit |
     | Legal |
     | Post Office |
     | Store Network |
     | TMS |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_CASE_REASON" are among the following values
     | AML enquiry from financial institution |
     | Activity not consistent with CDD/KYC |
     | Adverse media coverage - fiscal crime |
     | Benefit fraud suspected |
     | Cash activity |
     | Customer behaviour suspicious |
     | DAML required (high risk mortgage) |
     | Declined application/facility |
     | Failure to respond to CDD/EDD refresh |
     | Fraud activity |
     | Fraud ring/Organised Crime Group |
     | High level/Suspect gambling activity  |
     | High risk country gifted deposit  |
     | LEA Contact/Investigation |
     | Link to suspected criminal |
     | Modern Slavery/Human Trafficking concerns |
     | Other - see notes |
     | Post Office activity  |
     | Previously reported subject - continued suspicions |
     | Suspected breach of Sanctions |
     | Suspected illegal lottery/raffle |
     | Suspected vulnerable customer |
     | Suspicious activity on a dormant account |
     | Suspicious activity on a minor's account |
     | Suspicious/High Risk international transactions |
     | Tax evasion suspected |
     | Third party activity |
     | Transacting with high/extreme/sanction country |
     | Turnover/transactional activity outside KYC/CDD |
     | VAT/carousel fraud |
     |  |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_RAG_STATUS" are among the following values
     | Amber |
     | Green |
     | Red |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_KYC_REFRESH" are among the following values
     | N |
     | Y |
    And I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_CODE_C" are among the following values
     | N |
     | Y |
    And I logout

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_mgr    |
      | test_lpe_risksymgr|
      | test_lpe_snrinv |
      | test_lpe_supr   |
