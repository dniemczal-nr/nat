#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_S&P&AM @Visa_WFA_MASS @Visa_B2BC @Visa_WLM_ES_Alert_MassAction
Feature: Verify Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    When I perform the complete alert creation for "3" alerts using adhoc lookup with the following fields:
      | field               | value                |
      | Processing Group    | WLM Processing Group |
      | Data Source         | EntityB2BC           |
      | caasmessagetype     | OnboardingRequest    |
      | delta_record_flag   | Y                    |
      | organization        | B2BC                 |
      | screeningchannel    | RT                   |
      | screeningprofile    | test                 |
      | subject_name        | Shahabuddin DELAWAR  |
      | subject_type        | P                    |
      | subject_nationality | AF                   |
    And I am logging out
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Sanctions & PEP |
      | Organization Unit | <Organization>  |
    And I am searching for all alerts created today
    And I navigate and attach document to alerts for mass action if document attach is required "<Is Document Required>"
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | Jira Id    | User            | From Status            | To Status               | Organization | Alert Type        | Action                       | Reason                               | Comment      | Is Document Required |
      | VSAML-1606 | test_b2bc_sm_01 | Ready                  | RFI Raised              | B2BC         | SANCTIONS AND PEP | RFI Raised Mass              | Information Required                 | Test Comment | false                |
      | VSAML-1610 | test_b2bc_sm_01 | RFI Raised             | Enhanced Due Diligence  | B2BC         | SANCTIONS AND PEP | Enhanced Due Diligence Mass  | Match, Enhanced Due Diligence needed | Test Comment | true                 |
      | VSAML-1615 | test_b2bc_sm_01 | Enhanced Due Diligence | Under Compliance Review | B2BC         | SANCTIONS AND PEP | Under Compliance Review Mass | Compliance Review needed             | Test Comment | false                |
