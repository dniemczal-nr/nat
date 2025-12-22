#mvn clean verify -Dtags="@Visa_Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Sanity
Feature: Verify Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete alert creation for "3" alerts using adhoc lookup with the following fields:
      | field             | value     |
      | delta_record_flag | Y         |
      | subject_name      | Yahya Abu |
      | organization      | B2BC      |
      | subject_type      | P         |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am searching default alerts
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<AlertType>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | user                  | From Status | To Status        | Organization | AlertType         | Action                | Reason                            | Comment      |
      | test_admin_wfa_all_01 | Ready       | 2nd Level Review | B2BC         | SANCTIONS AND PEP | 2nd Level Review Mass | Additional Investigation Required | Test Comment |