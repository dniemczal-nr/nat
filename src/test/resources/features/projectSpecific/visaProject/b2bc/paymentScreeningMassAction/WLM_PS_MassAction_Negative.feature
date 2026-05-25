#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_TF @Visa_WFA_MASS @Visa_B2BC @Visa_WLM_PS_Alert_MassAction @Visa_Regression_Small
Feature: Verify negative test cases for WLM Payment Screening Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | messageinstructions   | Anthony George CENCI |
    And I am logging out
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | B2BC                  |
    And I am searching for all alerts created today
    And I select multiple Alerts raised by Mass Action on All Alerts

  @Outline_WlmPsMass6
  Scenario: VSAML-1675 Verify Alert Action from Ready to RFI Raised for different Organization Unit is not Allowed (Mass Action)
    When I click appropriate Mass Action for "B2BC" and "SANCTIONS AND PEP" on All Alerts
    And I enter Mass Action details "RFI Raised Mass" "Information Required" and "Test Comment" on All Alerts
    Then I assert mass action is not performed and error message is displayed for domain orgunit mismatch for "SANCTIONS AND PEP"

  Scenario: VSAML-1991 Verify Alert Action from Ready to 2nd Level Review for different Organization Unit is not Allowed (Mass Action)
    When I click appropriate Mass Action for "B2BC" and "SANCTIONS AND PEP" on All Alerts
    And I enter Mass Action details "2nd Level Review Mass" "Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review." and "Test Ready To 2nd Level Review Comment" on All Alerts
    Then I assert mass action is not performed and error message is displayed for domain orgunit mismatch for "SANCTIONS AND PEP"

