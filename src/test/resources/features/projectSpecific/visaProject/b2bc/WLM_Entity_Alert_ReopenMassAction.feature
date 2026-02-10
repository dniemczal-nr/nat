#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_S&P&AM @Visa_WFA_MASS @Visa_B2BC
Feature: Verify Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_admin_wfa_all_01"
    When I perform the complete alert creation for "3" alerts using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am searching default alerts
    And I select multiple Alerts raised by Mass Action on All Alerts

  Scenario Outline: Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    When I perform "Ready" to "2nd Level Review" mass action on selected alerts
      | Key          | Value          |
      | Organization | <Organization> |
      | Alert Type   | <Alert Type>   |
    And I change alert status from "2nd Level Review" to "<From Status>" on Alert Details page
      | Key                    | Value                      |
      | Is Maker For 2nd Level | <Is Maker For 2nd Level>   |
      | Second User            | test_admin_wfa_all_02      |
      | Outcome                | <Outcome For Prerequisite> |
      | Is Document Required   | True                       |
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | From Status       | To Status        | Organization | Alert Type        | Action  | Reason                            | Comment      | Outcome For Prerequisite           | Is Maker For 2nd Level |
      | Closed            | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open | Additional Investigation Required | Test Comment | Name and country mismatch          | True                   |
      | Closed With Issue | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open | Additional Investigation Required | Test Comment | Name and country match             | False                  |
      | Entity Rejected   | 2nd Level Review | B2BC         | SANCTIONS AND PEP | Re-Open | Additional Investigation Required | Test Comment | Close name match and country match | True                   |
