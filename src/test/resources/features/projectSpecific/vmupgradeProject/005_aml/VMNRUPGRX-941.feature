#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-941" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-941
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-941] - Test Cases Summary For New Fields to be added on Search All Alerts Generic View(Request 2a).

  Background:
    Given I open NetReveal Environment

   # Negative testing from #step3 need to be done manually

  Scenario Outline: Verify existence of fields and values at Search All Alerts, AML - Suspicious Activity
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I click element by id: "VMEIM__AllAlerts_SupplementaryAttributes"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Cash" from dropdown list with name: "AL_DOM_REP_REASON_CODE_PARENT"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME    | VALUE                           |
      | AL_DOM_REP_REASON_CODE | Large cash deposit amount(s)    |
      | AL_DOM_REP_REASON_CODE | Large cash withdrawal amount(s) |
      | AL_DOM_REP_REASON_CODE | Large volume of cash deposits   |
      | AL_DOM_REP_REASON_CODE | Multiple cash deposits          |
      | AL_DOM_REP_REASON_CODE | Multiple cash withdrawals       |
      | AL_DOM_REP_REASON_CODE | Unusual foreign exchange        |
    When I select value: "Cheque" from dropdown list with name: "AL_DOM_REP_REASON_CODE_PARENT"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME    | VALUE                                   |
      | AL_DOM_REP_REASON_CODE | Large cheque transaction amount(s)      |
      | AL_DOM_REP_REASON_CODE | Large volume of cheque transactions     |
      | AL_DOM_REP_REASON_CODE | Multiple cheques from different sources |
    When I select value: "Deposits" from dropdown list with name: "AL_DOM_REP_REASON_CODE_PARENT"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME    | VALUE                             |
      | AL_DOM_REP_REASON_CODE | Deposit(s) from high risk country |
      | AL_DOM_REP_REASON_CODE | Multiple Branches                 |
      | AL_DOM_REP_REASON_CODE | Unusual safe deposit box activity |
      | AL_DOM_REP_REASON_CODE | Unusually high deposit amount(s)  |
      | AL_DOM_REP_REASON_CODE | Unusually high deposit volume     |
    When I select value: "Other" from dropdown list with name: "AL_DOM_REP_REASON_CODE_PARENT"
    Then I see only following values in dropdown field
      | DROPDOWN FIELD NAME    | VALUE               |
      | AL_DOM_REP_REASON_CODE | Intended Use breach |
      | AL_DOM_REP_REASON_CODE | Tip off             |
    When I select value: "Suspicious Presentation" from dropdown list with name: "AL_DOM_REP_REASON_CODE_PARENT"
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME    | VALUE                                        |
      | AL_DOM_REP_REASON_CODE | Branch distant from customer address         |
      | AL_DOM_REP_REASON_CODE | Customer reluctant to provide information    |
      | AL_DOM_REP_REASON_CODE | Identification concerns                      |
      | AL_DOM_REP_REASON_CODE | Incomplete/Inconsistent customer information |
      | AL_DOM_REP_REASON_CODE | Suspicious behaviour                         |
    And I select value: "CR13Test" from multi-choice dropdown list with name: "allAlerts.CHECK_NAME"
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE |
      | QA_FLAG             | Yes   |
      | QA_FLAG             | No    |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE         |
      | allAlerts.TIME_PERIOD         | Daily         |
      | allAlerts.TIME_PERIOD         | Weekly        |
      | allAlerts.TIME_PERIOD         | Monthly       |
      | allAlerts.TIME_PERIOD         | ForEachRecord |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE |
      | QA_OUTCOME          | Amber |
      | QA_OUTCOME          | Green |
      | QA_OUTCOME          | Red   |
    And I see only following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE              |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPCC Description  |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPKMT Description |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPKO Description  |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPL Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPMT Description  |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPO Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #NPS Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PCC Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PFE Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PKMY Description  |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PKO Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PL Description    |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PM Description    |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PMT Description   |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PO Description    |
      | allAlerts.VM_PRODUCT_SEGMENT  | #PS Description    |
    And I see date range field: "QA Performed On"
    Then I assert that I can see any element with text "Alerted Account ID"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
