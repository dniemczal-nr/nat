#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_PF_LM @Visa_WFA_MASS @Visa_B2BC @Visa_PF_LM_Alert_MassAction @Visa_Workflows
Feature: Verify negative test cases for Payment Fraud Live Monitoring Alert workflow with Mass Actions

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
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page

  @Outline_PfLmNegativeMass1
  # This test case is redundant as VPL Key action is not visible for B2BC org user
#  Scenario: VSAML-1993 Verify Alert Action from Ready To In Process for different organization unit is not allowed (Mass Action)
#    When I click appropriate Mass Action for "VPL" and "FRAUD - PAYMENT" on All Alerts
#    And I enter Mass Action details "In Process Mass" "Other" and "Test Comment Ready To In Process Mass Negative" on All Alerts
#    Then I assert Ready to In Process mass action is not performed and error message is displayed for orgunit mismatch

  Scenario: VSAML-1694 Verify Alert Action from RFI Raised to 2nd Level Review for same Organization Unit & different Alert Type is not Allowed (Mass Action)
    When I click appropriate Mass Action for "B2BC" and "FRAUD - PAYMENT" on All Alerts
    And I enter Mass Action details "In Process Mass" "Other" and "Test Comment Ready To In Process Mass" on All Alerts
    Then I assert that Alert statuses are "In Process" on All Alerts Page after Mass Action for Payment Fraud
    And I clear filters from Matching Alerts table on All Alerts Page
    When I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "B2BC" and "FRAUD - PAYMENT" on All Alerts
    And I enter Mass Action details "RFI Raised Mass" "Information Required" and "Test Comment In Process To RFI Raised Mass" on All Alerts
    Then I assert that Alert statuses are "RFI Raised" on All Alerts Page after Mass Action for Payment Fraud
    And I clear filters from Matching Alerts table on All Alerts Page
    When I select multiple alerts for mass action on All Alerts Page
    When I click appropriate Mass Action for "B2BC" and "FILTERING TRANSACTIONS" on All Alerts
    And I enter Mass Action details "2nd Level Review Mass" "Potential Match" and "Test Comment Negative" on All Alerts
    Then I assert mass action is not performed and error message is displayed for domain orgunit mismatch for "FILTERING TRANSACTIONS"
