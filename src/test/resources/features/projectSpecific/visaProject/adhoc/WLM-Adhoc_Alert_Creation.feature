#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Positive_Scenario @Visa_Regression @Visa_Smoke @Adhoc_Lookup @WFA_SINGLE @Visa_Regression_Small
Feature: Verify alert creation for b2bc workflow using adhoc lookup in WLM

  Background:
    Given I open NetReveal Environment

  @Outline_Adhoc_Lookup_Entity_Screening
  Scenario: Verify entity screening alert creation for b2bc workflow using adhoc lookup
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | Processing Group      | WLM Processing Group |
      | Data Source           | EntityB2BC           |
      | delta_record_flag     | Y                    |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | screeningtype         | U                    |
      | subject_name          | Shahabuddin DELAWAR  |
    And I logout
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Date From     | 03/03/2026      |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    Then I assert alert id display on Alert Management tab

  @Outline_Adhoc_Lookup_Payment_Screening
  Scenario: Verify payment screening alert creation for b2bc workflow using adhoc lookup
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | sanctionscheckenabled | Y                    |
      | screeningchannel      | RT                   |
      | messageinstructions   | Anthony George CENCI |
    And I logout
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Date From     | 01/01/2000            |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I click on Alert Detail header to navigate to Alert Details page
    Then I assert alert id display on Alert Management tab

