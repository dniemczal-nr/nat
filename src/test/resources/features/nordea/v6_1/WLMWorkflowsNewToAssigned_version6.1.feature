#mvn clean verify -Dtags="@Workflows_6.1" -DNRversion="6.1"

@NetReveal_6.1
@Workflows_6.1
Feature: changing the WLM Alert's status from New to Assigned

  Background: The list of alerts in status New is displayed
    Given I open NetReveal Environment
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am going to WLM Investigator -> Search -> Real-Time Transaction Alerts
    And I am providing and submitting a search criteria on Real-Time Transaction Alerts:
      | field             | value      |
      | Alert Date (From) | 28/11/2018 |
      | Status            | New        |
    Then I have a list of alerts displayed on Real-Time Transaction Alerts

  Scenario: changing the WLM Alert's status from New to Assigned with minimum steps
    Given I am selecting a Real Time WLM Alert in Status New by clicking on Alert ID
    When I am on Real Time Alert Details screen
    And I am selecting the workflow action:
      | field                  | value  |
      | Select Workflow Action | Assign |
    And I am clicking on Perform button
    And I am on Assign screen
    And I am selecting a user:
      | field        | value          |
      | Assigned to: | admin lastname |
    And I am clicking on Save button
    Then I am back on Real Time Alert Details screen
    And The alert's status is changed to Assigned
    And The selected user "admin lastname" is displayed in Assigned to: field
