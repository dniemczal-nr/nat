#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

#@Visa_Regression @Visa_WFA_PF_LM @Visa_WFA_MASS @Visa_B2BC @Visa_PF_LM_Alert_MassAction
Feature: Verify Payment Fraud Live Monitoring Alert workflow with Reopen Mass Actions

  Background:
    Given I create "2" alerts for payment fraud using caas api
      | fieldName                 | expectedValue |
      | uniqueTransactionType     | Original      |
      | uniquePaymentType         | P2A           |
      | uniqueBaseAmt             | 10000.99      |
      | uniqueRescreeningFlag     | false         |
      | uniqueContraPaymentFlag   | false         |
      | uniqueEntityType          | Payer         |
      | uniqueId                  | ENTITY011     |
      | uniquePaymentDate         | 2025-08-01    |
      | uniqueprmyIndustryClsfnCd | 111419        |
    And I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I get alert id's for alerts created by caas api for payment fraud
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today

#  @Outline_PfLmReopenMass1
  Scenario Outline: <Jira Id> Verify Payment Fraud Live Monitoring alert workflow mass action from "<From Status>" to "<To Status>"
    When I select multiple alerts for mass action on All Alerts Page
    And I perform "Ready" to "In Process" mass action on selected payment fraud alerts
      | Key          | Value          |
      | Organization | <Organization> |
      | Alert Type   | <Alert Type>   |
      | Reason       | Other          |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I select multiple alerts for mass action on All Alerts Page
    And I perform "In Process" to "2nd Level Review" mass action on selected payment fraud alerts
      | Key          | Value                 |
      | Organization | <Organization>        |
      | Alert Type   | <Alert Type>          |
      | Reason       | Second opinion needed |
    And I change alert status from "2nd Level Review" to "<From Status>" on Alert Details page for PF LM Alerts
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | <Second User>              |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action for Payment Fraud

    Examples:
      | Jira Id    | From Status      | To Status        | Organization | Alert Type      | Action       | Reason                            | Comment      | Outcome For Prerequisite | Is Maker For 2nd Level | Second User     |
      | VSAML-1692 | Payment Released | 2nd Level Review | B2BC         | FRAUD - PAYMENT | Re-Open Mass | Additional Investigation Required | Test Comment |                          | True                   | test_b2bc_sm_02 |
      | VSAML-1693 | Payment Rejected | 2nd Level Review | B2BC         | FRAUD - PAYMENT | Re-Open Mass | Additional Investigation Required | Test Comment |                          | True                   | test_b2bc_sm_01 |


#  @Outline_PfLmReopenMass2
  Scenario: VSAML-2023 Verify Payment Fraud Live Monitoring alert workflow mass action from "Source Rejected/Recalled" to "Ready"
    When I change alert status from "Ready" to "Source Rejected/Recalled" on Alert Details page for PF LM Alerts
      | Key                    | Value           |
      | Is Maker For 2nd Level | false           |
      | Second User            | test_b2bc_sm_02 |
      | Outcome                |                 |
      | Is Document Required   | false           |
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "B2BC" and "FRAUD - PAYMENT" on All Alerts
    And I enter Mass Action details "Re-Open Mass" "Additional Investigation Required" and "Test Comment" on All Alerts
    Then I assert that Alert statuses are "Ready" on All Alerts Page after Mass Action for Payment Fraud
