#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_PF_LM @Visa_WFA_MASS @Visa_B2BC @Visa_PF_LM_Alert_MassAction @Visa_Workflows @Amit_123
Feature: Verify Payment Fraud Live Monitoring Alert workflow with Mass Actions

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

  @Outline_PfLmMass1
  Scenario Outline: <Jira Id> Verify Payment Fraud Live Monitoring alert workflow mass action from "<From Status>" to "<To Status>"
    When I navigate and attach document to alerts for mass action on payment fraud if document attach is required "<Is Document Required>"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action for Payment Fraud

    Examples:
      | Jira Id    | From Status      | To Status               | Organization | Alert Type      | Action                       | Reason                   | Comment      | Is Document Required |
      | VSAML-1683 | Ready            | In Process              | B2BC         | FRAUD - PAYMENT | In Process Mass              | Other                    | Test Comment | false                |
      | VSAML-1685 | In Process       | RFI Raised              | B2BC         | FRAUD - PAYMENT | RFI Raised Mass              | Information Required     | Test Comment | false                |
      | VSAML-1689 | RFI Raised       | 2nd Level Review        | B2BC         | FRAUD - PAYMENT | 2nd Level Review Mass        | Second opinion needed    | Test Comment | true                 |
      | VSAML-2025 | 2nd Level Review | RFI Raised              | B2BC         | FRAUD - PAYMENT | RFI Raised Mass              | Information Required     | Test Comment | false                |
      | VSAML-1690 | RFI Raised       | Under Compliance Review | B2BC         | FRAUD - PAYMENT | Under Compliance Review Mass | Compliance Review needed | Test Comment | true                 |


  @Outline_PfLmMass2
  Scenario Outline: <Jira Id> Verify Payment Fraud Live Monitoring alert workflow mass action from "<From Status>" to "<To Status>"
    When I navigate and attach document to alerts for mass action on payment fraud if document attach is required "<Is Document Required>"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action for Payment Fraud

    Examples:
      | Jira Id      | From Status      | To Status               | Organization | Alert Type      | Action                       | Reason                   | Comment      | Is Document Required |
      | R_VSAML-1683 | Ready            | In Process              | B2BC         | FRAUD - PAYMENT | In Process Mass              | Other                    | Test Comment | false                |
      | VSAML-1686   | In Process       | 2nd Level Review        | B2BC         | FRAUD - PAYMENT | 2nd Level Review Mass        | Second opinion needed    | Test Comment | false                |
      | VSAML-1691   | 2nd Level Review | Under Compliance Review | B2BC         | FRAUD - PAYMENT | Under Compliance Review Mass | Compliance Review needed | Test Comment | true                 |


  @Outline_PfLmMass3
  Scenario Outline: <Jira Id> Verify Payment Fraud Live Monitoring alert workflow mass action from "<From Status>" to "<To Status>"
    When I navigate and attach document to alerts for mass action on payment fraud if document attach is required "<Is Document Required>"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                |
      | Type/Sub-Type     | Fraud - Payment B2BC |
      | Organization Unit | B2BC                 |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action for Payment Fraud

    Examples:
      | Jira Id      | From Status | To Status               | Organization | Alert Type      | Action                       | Reason                   | Comment      | Is Document Required |
      | R_VSAML-1683 | Ready       | In Process              | B2BC         | FRAUD - PAYMENT | In Process Mass              | Other                    | Test Comment | false                |
      | VSAML-1992   | In Process  | Under Compliance Review | B2BC         | FRAUD - PAYMENT | Under Compliance Review Mass | Compliance Review needed | Test Comment | false                |
