#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-933" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-933
@2.9_regression
@aml_regression
@full_regression

Feature: [VMNRUPGRX-933] 12.AML Suspicious Activity Investigations->12.5. Viewing AML Suspicious Activity Case Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User views AML Suspicious Activity Case Details and verifies fields and actions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click on supplementary attributes : "ab-section-divider"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Date From     | 01/01/2015                |
      | Type/Sub-Type | AML - Suspicious Activity |
    And I click element by id: "Search"
    And I see section with name: "Matching Cases"
    And I wait for end of the processing
    And I select the first available case on All Cases Page
    Then I assert that I can see any element with the following texts
      | Name                   |
      | Alternative Identifier |
      | Description            |
      | Type/Sub-Type          |
      | Organization Unit      |
      | Risk                   |
      | Due Date               |
      | Case Reason            |
      | Closure Code           |
      | KYC Refresh            |
      | Glossary Code          |
      | Code C Applied         |
      | Next Task Due          |
      | Priority               |
      | Case Age               |
      | Assigned To            |
      | Created On             |
      | Assigned By            |
      | Closed On              |
      | QA Flag                |
      | QA Outcome             |
      | No of Customers        |
      | No of Alerts           |
      | Linked to Minor Group  |
      | Cancel                 |
      | Change Case Type       |
      | Update Case Details    |
    And I assert that field with id "VMAML_CaseDetails_SA__VMAML__CaseName_Edit_v32_SA" is mandatory
    And I assert that field with id "VMAML_CaseDetails_SA__VMAML__CaseDescription_SpellCheck_Edit_v32_SA" is mandatory
    And I assert that field with id "VMAML_CaseDetails_SA__CASE_RISK" is mandatory
    And I assert that field with id "VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA" is mandatory
    When I enter value: "" to text field with Id: "VMAML_CaseDetails_SA__VMAML__CaseName_Edit_v32_SA"
    And I enter value: "" to text field with Id: "VMAML_CaseDetails_SA__VMAML__CaseDescription_SpellCheck_Edit_v32_SA"
    And I select first value from dropdown list with id: "VMAML_CaseDetails_SA__CASE_RISK"
    And I enter value: "" to text field with Id: "VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Update Case Details"
    Then I should see message: "CFG-10021 - Name is mandatory."
    And I should see message: "CFG-10021 - Description is mandatory."
    And I should see message: "CFG-10021 - Risk is mandatory."
    And I should see message: "CFG-10021 - Due Date is mandatory."
    And I assert that all values in dropdown field "CASE_RISK" are among the following values
      | High   |
      | Medium |
      | Low    |
    And I assert that all values in dropdown field "VM_AML_CASE_REASON" are among the following values
      | AML enquiry from financial institution             |
      | Activity not consistent with CDD/KYC               |
      | Adverse media coverage - fiscal crime              |
      | Benefit fraud suspected                            |
      | Cash activity                                      |
      | Customer behaviour suspicious                      |
      | DAML required (high risk mortgage)                 |
      | Declined application/facility                      |
      | Failure to respond to CDD/EDD refresh              |
      | Fraud activity                                     |
      | Fraud ring/Organised Crime Group                   |
      | High level/Suspect gambling activity               |
      | High risk country gifted deposit                   |
      | LEA Contact/Investigation                          |
      | Link to suspected criminal                         |
      | Modern Slavery/Human Trafficking concerns          |
      | Other - see notes                                  |
      | Post Office activity                               |
      | Previously reported subject - continued suspicions |
      | Suspected breach of Sanctions                      |
      | Suspected illegal lottery/raffle                   |
      | Suspected vulnerable customer                      |
      | Suspicious activity on a dormant account           |
      | Suspicious activity on a minor's account           |
      | Suspicious/High Risk international transactions    |
      | Tax evasion suspected                              |
      | Third party activity                               |
      | Transacting with high/extreme/sanction country     |
      | Turnover/transactional activity outside KYC/CDD    |
      | VAT/carousel fraud                                 |
    And I assert that all values in dropdown field "VM_AML_CLOSURE_CODE" are among the following values
      | #S1 No suspicions regarding the source of funds or the activity on the account                                         |
      | #S2 One off unusual event                                                                                              |
      | #S3 Transaction/s not consistent with the expectations of the product use however no suspicions on SoF or the activity |
      | #S4 Law Enforcement investigation already in progress                                                                  |
      | #S5 Service charge avoidance                                                                                           |
      | #S6 Activity consistent with the customer profile / anticipated use of account                                         |
      | #S7 Disclosure submitted in the previous 90 days - no update required                                                  |
      | #S8 Service charge avoidance via Post Office channel                                                                   |
      | #S10 Activity already reported via AML alert                                                                           |
      | #S11 Defensive reporting                                                                                               |
      | #S13 Invalid SAR report                                                                                                |
      | #S14 Early repayment charge avoidance                                                                                  |
      | #S15 Activity driven by promotional rates                                                                              |
      | #S16 Subsequent investigation removed need for disclosure                                                              |
    And I assert that all values in dropdown field "VM_AML_KYC_REFRESH" are among the following values
      | N |
      | Y |
    And I assert that all values in dropdown field "VM_AML_CODE_C" are among the following values
      | N |
      | Y |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
      | test_lpe_fraudtech  |