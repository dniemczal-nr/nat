@EIM_AddTask_Mass
Feature: Verify Mass Action for adding Task to selected Alerts

  Background:
    Given I open NetReveal Environment

  Scenario: Verify EIM Framework Mass Action for adding Task to selected Alerts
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
    And I click on create new task for selected alerts
    Then I assert for warning when saving Task without providing description and due date
    When I provide Description, Due Date, Reminder as "2 hours" and Priority as "Medium" then hit on Save
    And I am searching default alerts
    Then I assert that following reason: "Task required" is present on Alert Audit Log page for all alerts for Mass Action