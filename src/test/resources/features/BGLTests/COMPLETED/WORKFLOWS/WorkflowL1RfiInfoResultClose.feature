#mvn clean verify -Dtags="@L1AnalystSearchAlertAssignToMeRequestForInfoResultClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystSearchAlertAssignToMeRequestForInfoResultClose
@EBE000407-212
@BGL
@WORKFLOWS

Feature: Workflow: L1 request for info, info result, close
  Description:
  L1 Analyst search alert
  L1 Analyst assign to me
  L2 Analyst request for info
  L2 Analyst info result
  L2 Analyst close

  Background:
    Given I open NetReveal Environment

  Scenario: L1 Analyst, search alert, assign to me, request information, info result, close
     When I find in database alert:
       | Assigned to   | Tech L1 Analyst    |
       | Org Unit      | Commercial         |
       | Type/sub-type | CA - Non Sensitive |
       | Status        | New                |
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Commercial         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click Request Information button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed  |
      | Comment | AutoTest - Request Information |
    Then I assert that the alert properties are correct:
      | Status      | Awaiting Information                 |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Request Information                  |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Additional information needed        |
      | Comment     | AutoTest - Request Information       |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
      | Comment     | AutoTest                             |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I click Info Result button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete       |
      | Comment | AutoTest -  Info Result |
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Info Result                        |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Answer Incomplete                    |
      | Comment     | AutoTest -  Info Result              |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click Request Information button
    And I provide reason and comment and click save button:
      | Reason  | Additional information needed  |
      | Comment | AutoTest - Request Information |
    And I am on Alert Details Page and I click Info Result button
    And I provide reason and comment and click save button:
      | Reason  | Answer Incomplete       |
      | Comment | AutoTest -  Info Result |
    Then I am on Alert Details Page and I assert that Analyst note is correct
    When I am on Alert Details Page and I update Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Duplicate        |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Duplicate                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
      | Comment     | AutoTest                             |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out















