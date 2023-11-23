@all
@screen
@P2
@CaseDetailsScreen
Feature: [BASE][P2] Screen Common - Case Details

  # DNBPLATMIG-2970 overrides by DNBPLATMIG-4880

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3002
  Scenario: [AC S1][DNBPLATMIG-3002] Case Name - Case UI change to Old UI when open case from Alert by click on Case name on Alert Management tab
    When I click on tab with label: "CDD Alerts"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click on tab with label: "Alert Management"
    And I click on link with text: "CHINAMASA, PATRICK"
    Then I see value: "CHINAMASA, PATRICK" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

  @DNBPLATMIG-3189
  Scenario Outline: [AC S1][DNBPLATMIG-3189] Case Name - Case Name is not displayed correctly (Create a new AML Case on Customer via one click)
    When I go to Customer with name: "FREYA ALLAN"
    And I hove toolbar button with name: "Create a new AML case on Customer" and select value: "<domain>"
    Then I see value: "ALLAN, FREYA" in field: "pairRight fieldspan_DNB_AML_CreateCaseTC_CaseName"
    And I logout from application

    Examples:
      | domain        |
      | AML- External |
#      | AML - Suspicious Activity |
#      | AML - Manual              |


  @DNBPLATMIG-3189
  Scenario Outline: [AC S1][DNBPLATMIG-3189] Case Name - Case Name is not displayed correctly (Create a new AML Case on Customer via toolbar button)
    When I go to Customer with name: "<customer>"
    And I click icon button with hint: "Create a new AML case on Customer"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_DNB_AML_CreateCaseTC_CaseName_Edit"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

    Examples:
      | domain                       | customer                | caseName                 |
      | AML                          | JEREMY CLARCSON         | CLARCSON, JEREMY         |
      | AML - Suspicious Activity    | CYRIL ALLEN CYRIL       | ALLEN CYRIL, CYRIL       |
      | AML - Manual                 | HERBERT MURERWA HERBERT | MURERWA HERBERT, HERBERT |
      | AML - External               | VICTORIA SHEIMAN        | SHEIMAN, VICTORIA        |
      | AML - External Employee      | WAI WAI THAR            | WAI WAI THAR,            |
      | CDD - Customer Acceptance    | JEREMY CLARCSON         | CLARCSON, JEREMY         |
      | CDD - Employee               | CYRIL ALLEN CYRIL       | ALLEN CYRIL, CYRIL       |
      | ODD - Employee               | HERBERT MURERWA HERBERT | MURERWA HERBERT, HERBERT |
      | CDD - ODD                    | VICTORIA SHEIMAN        | SHEIMAN, VICTORIA        |
      | WLM - Employee               | WAI WAI THAR            | WAI WAI THAR,            |
      | WLM - Sanctions & PEP        | JEREMY CLARCSON         | CLARCSON, JEREMY         |
      | WLM - Filtering Transactions | CYRIL ALLEN CYRIL       | ALLEN CYRIL, CYRIL       |

  @DNBPLATMIG-3189
  Scenario: [AC S1][DNBPLATMIG-3189] Case Name - Case Name is not displayed correctly (Link To New Case)
    When I go to any active Alert with status: "New", type: "CDD - Customer Acceptance" and with main customer name: "PATRICK CHINAMASA"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "CHINAMASA, PATRICK" in field: "pairRight fieldspan_DNB_AML__CaseName_Edit"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    Then I see value: "CHINAMASA, PATRICK" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

  @DNBPLATMIG-2901
  Scenario: [AC S1][DNBPLATMIG-2901] Check case details, For subjects tree, while on Person -> Customer -> Addresses or Accounts plus sign
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "%SCOTT LANG%" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click icon button with hint: "Create a new AML case on Customer"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I click element by id: "EIM_CaseSummary_Subjectstab"
    And I click icon button with hint: "bP/PMNOFX100105071000604A"
    And I click icon button with hint: "bP/PMNOFX100105071000604A/Customer: SCOTT LANG (220422442)/Accounts"
    And I do not see warning containing message: "CFG-10011"
    And I logout from application

  @DNBPLATMIG-3361_prerequirement
  Scenario Outline: Linking customer to the <domain> alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I link Alert to New Customer as Main Subject with customerName: "<custName>"
    And I logout from application

    Examples:
      | domain    | custName          |
      | CDD - ODD | PATRICK CHINAMASA |

  @DNBPLATMIG-3361
  Scenario Outline: [AC S5][DNBPLATMIG-3361] The Permission should not change, only the name of Prg-NR_Agrmt_Banks_WLMRT_Payment-DNB
  group
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see field with label: "SUBJECT_PEP_DESC" in section: "Subject Details"
    And I see field with label: "SUBJECT_PEP_TYPE_DESC" in section: "Subject Details"
    And I see field with label: "SUBJECT_SELF_PEP_DESC" in section: "Subject Details"
    And I see field with label: "SUBJECT_SELFPEP_TYPE_DESC" in section: "Subject Details"
    And I see field with label: "SUBJECT_SANCTIONED_DESC" in section: "Subject Details"
    And I see field with label: "SUBJECT_CDD_RISK" in section: "Subject Details"
    And I logout from application

    Examples:
      | domain                    | customer                               |
      | AML - Suspicious Activity | SAMIRA SHAHBANDAR                      |
      | CDD - Customer Acceptance | PATRICK CHINAMASA                      |
      | CDD - Employee            | Jens Stoltenberg                       |
      | CDD - ODD                 | PATRICK CHINAMASA                      |
      | WLM - Employee            | HALA SADDAM HUSSEIN AL-TIKRITI         |
      | WLM - Sanctions & PEP     | KHAWLA BARZAN IBRAHIM HASAN AL-TIKRITI |