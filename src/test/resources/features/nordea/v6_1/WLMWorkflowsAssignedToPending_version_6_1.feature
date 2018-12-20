#mvn clean verify -Dtags="@Workflows_6.1" -DNRversion="6.1"

@NetReveal_6.1
@Workflows_6.1
@Pending_6.1
Feature: changing the WLM Alert's status from Assigned to Pending

  Background: The list of alerts in status Assigned is displayed
    Given I open NetReveal Environment
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am going to WLM Investigator -> Search -> Real-Time Transaction Alerts
    And I am providing and submitting a search criteria on Real-Time Transaction Alerts:
      | field             | value      |
      | Alert Date (From) | 28/11/2018 |
      | Status            | Assigned   |
    Then I have a list of alerts displayed on Real-Time Transaction Alerts

  Scenario: changing the WLM Alert's status from Assigned to Pending with minimum steps
    Given I am selecting a Real Time WLM Alert by clicking on Alert ID
    When I am on Real Time Alert Details screen
    And I am selecting the workflow action:
      | field                  | value                           |
      | Select Workflow Action | Request Transaction Information |
    And I am providing an Audit Comment
    And I am clicking on Perform button
    And I am on Email Reports screen
#    And I am selecting Report Template Name
#    And I am clicking on Next button
#    And I am on Email Body screen
#    And I am clicking on Next button
#    And I am on on Email Address screen
#    And I am clicking on Next button
#    And I am on Show Match Information screen
#    And I am clicking on Send button
#    Then I am back on Real Time Alert Details screen
#    And The alert's status is changed to Pending
