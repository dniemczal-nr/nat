@EIM_Notification
Feature: Verify Mass Action for Sending Notification to EIM User for selected Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify EIM Framework Mass Action for Sending Notification to EIM User for selected Alerts
    Given I log into NetReveal as "<user1>"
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
    And I click on send notification for selected alerts
    And I search and select for "Admin (WFA all) 02 Test" user in "WLM Investigation Group" group on the Search EIM User Page
    And I try to send the Notification without entering Text
    Then I assert for warning when clicking on send button without providing any Notification message
    When I enter text on Send Notification screen
    And I am logging out
    When I log into NetReveal as "<user2>"
    And I click on new notification received
    Then I assert that new notification is received status is changed to "Read"

    Examples:
      | user1                 | user2                  |
      | test_admin_wfa_all_01 | test_admin_wfa_all_02  |