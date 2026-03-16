#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Positive_Scenario @Visa_Regression @WFA_SINGLE @Visa_Smoke @Adhoc_Lookup
Feature: Verify alert workflow for entity Screening for b2bc workflow.

  Background:
    Given I open NetReveal Environment

  Scenario: Verify entity screening alert creation for b2bc workflow using adhoc lookup
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field               | value                |
      | Processing Group    | WLM Processing Group |
      | Data Source         | EntityB2BC           |
      | delta_record_flag   | Y                    |
      | subject_name        | Shahabuddin DELAWAR  |
      | organization        | B2BC                 |
      | subject_type        | P                    |
      | caasmessagetype     | OnboardingRequest    |
      | screeningprofile    | test                 |
      | screeningchannel    | RT                   |
      | subject_nationality | AFGHANISTAN          |
    And I logout
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    Then I assert alert id display on Alert Management tab

  Scenario: Verify payment screening alert creation for b2bc workflow using adhoc lookup
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field                 | value                |
      | Processing Group      | WLM Processing Group |
      | Data Source           | PaymentB2BC          |
      | delta_record_flag     | Y                    |
      | additionalmessageinfo | Safia FARKASH  |
      | paymenttype           | C                    |
      | caasmessagetype       | PaymentScanRequest   |
      | screeningprofile      | test                 |
      | screeningchannel      | RT                   |

    And I logout
    And I log into NetReveal as "test_b2bc_sm_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I click on Alert Detail header to navigate to Alert Details page
    Then I assert alert id display on Alert Management tab

