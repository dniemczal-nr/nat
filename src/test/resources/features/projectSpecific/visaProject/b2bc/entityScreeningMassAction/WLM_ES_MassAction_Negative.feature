#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_S&P&AM @Visa_WFA_MASS @Visa_B2BC @Visa_WLM_ES_Alert_MassAction @Visa_Workflows
Feature: Verify negative test cases for WLM Entity Screening Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    When  I create "2" alerts for entity screening using caas api
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I get alert id's for alerts created by caas api for WLM
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | B2BC            |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page

  @Outline_WlmEsMass4
  Scenario: VSAML-1621 Verify Alert Action from Ready to RFI Raised for different Organization Unit is not Allowed (Mass Action)
    When I click appropriate Mass Action for "B2BC" and "FILTERING TRANSACTIONS" on All Alerts
    And I enter Mass Action details "RFI Raised Mass" "Information Required" and "Test Comment" on All Alerts
    Then I assert mass action is not performed and error message is displayed for domain orgunit mismatch for "FILTERING TRANSACTIONS"

  Scenario: VSAML-1622 Verify Alert Action from Enhanced Due Diligence to 2nd Level Review for different Organization Unit is not Allowed (Mass Action)
    When I click appropriate Mass Action for "B2BC" and "SANCTIONS AND PEP" on All Alerts
    And I enter Mass Action details "2nd Level Review Mass" "Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review." and "Test Ready To 2nd Level Review Comment" on All Alerts
    Then I assert that Alert statuses are "2nd Level Review" on All Alerts Page after Mass Action on CaaS alerts
    When I navigate and attach document to alerts for mass action on WLM Entity Screening if document attach is required "true"
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "B2BC" and "SANCTIONS AND PEP" on All Alerts
    And I enter Mass Action details "Enhanced Due Diligence Mass" "Match, Enhanced Due Diligence needed" and "Test 2nd Level Review To Enhanced Due Diligence Comment" on All Alerts
    Then I assert that Alert statuses are "Enhanced Due Diligence" on All Alerts Page after Mass Action on CaaS alerts
    And I clear filters from Matching Alerts table on All Alerts Page
    When I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "B2BC" and "FILTERING TRANSACTIONS" on All Alerts
    And I enter Mass Action details "2nd Level Review Mass" "Potential Match" and "Test Comment" on All Alerts
    Then I assert mass action is not performed and error message is displayed for domain orgunit mismatch for "FILTERING TRANSACTIONS"

