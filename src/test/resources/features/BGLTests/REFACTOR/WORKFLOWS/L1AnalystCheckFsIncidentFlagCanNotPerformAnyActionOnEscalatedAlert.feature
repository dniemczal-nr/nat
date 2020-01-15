#mvn clean verify -Dtags="@L1AnalystCheckFsIncidentFlagCanNotPerformAnyActionOnEscalatedAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystCheckFsIncidentFlagCanNotPerformAnyActionOnEscalatedAlert
@EBE000407-213
@EBE000407-214
@EBE000407-218
@BGL
@WORKFLOWS


Feature: Check that L1 Analyst can not perform any action on escalated automated alert (Customers Fs Flag - Yes)

  Background:
    Given I open NetReveal Environment

  Scenario: L1 Analyst, check that L1 can not perform any action on escalated alert (Customers Fs Flag - Yes)
    When I find in database alert:
      | Assigned to                   | Tech L2 Investigator |
      | Org Unit                      | Commercial           |
      | Type/sub-type                 | CA - Non Sensitive   |
      | Fs flag                       | Yes                  |
      | Status                        | Escalated             |
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I assert that the alert properties are correct:
      | Type/sub-type    | CA - Non Sensitive   |
      | Status           | Escalated            |
      | Assigned To      | Tech L2 Investigator |
      | Fs incident flag | Yes                  |
    And I assert that user can not perform any action on alert
    And I am on Main Menu
    And I am logging out
















