#mvn clean verify -Dtags="@L2AssignEditEscalatedManualAlertWithFiscalFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2AssignEditEscalatedManualAlertWithFiscalFlag
@EBE000407-206
@BGL
@workflow
@todo
  #todo: wkow - sprawdzić i poprawić

Feature: L2, edit escalated manual alert (L1) with fiscal flag
  Description: L2, edit escalated manual alert (L1) with fiscal flag

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
     #| Fiscal Flag   | Yes |
    #todo: wkow: map Fiscal Flag after BGL Build
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Detail Page and I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest                     |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - 'Assign to me' --> Edit
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    Then I assert that user can not perform any action on alert
    And I am on Alert Details Page and I assign the alert to myself
    And I assert that the alert properties are correct:
      | status        | Escalated                                 |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | CA - Non Sensitive                        |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to Me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    #And I am on Alert Details Page and I edit:
      # | Description   | AutoTest - L1, Create a manual alert (L1), edited description test |
     # Then I assert that the alert properties are correct:
       # | Description   | AutoTest - L1, Create a manual alert (L1), edited description test |
      #| Status  | Escalated |
    #todo: wkow: implement after BGL Build
    And I am on Main Menu
    And I am logging out