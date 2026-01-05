@EIM_Framework_Notes
Feature: Verify Mass Action for Attaching new Notes to Alerts

  Background:
    Given I open NetReveal Environment

  Scenario: Verify EIM Framework Mass Action for Adding new Notes to Alerts
    Given I log into NetReveal as "test_admin_wfa_all_01"
    When I perform the complete alert creation for "3" alerts using adhoc lookup with the following fields:
      | field             | value        |
      | delta_record_flag | Y            |
      | subject_name      | Min Seok KIM |
      | organization      | B2BC         |
      | subject_type      | P            |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am searching default alerts
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click again on Attach new Notes to Selected Alerts
    Then I assert for warning when saving Attach new Notes option without providing any Notes
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click on Attach new Notes to Selected Alerts
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I am searching default alerts
    Then I assert that following reason: "Other" is present on Alert Audit Log page for all alerts