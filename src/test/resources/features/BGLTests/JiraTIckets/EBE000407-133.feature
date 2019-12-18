#mvn clean verify -Dtags="@EBE000407-133" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-133
@BGL
@WORKFLOWS
@FORTIS_CLONE
  @todo
  #todo: lw0: sprawdzić czy działa / poprawić albo wywalić jeśli jest zduplikowane?

Feature: EBE000407-133
  Description: Check Reason in audit log for linking the alert to new case

  Background:
    Given I open NetReveal Environment

  Scenario: Check Reason in audit log for linking the alert to new case
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "CUST*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                    |
      | Description | AutoTest - EBE000407-133 |
      | Score       | 8888                     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field       | value                    |
      | Name        | Test                     |
      | Description | AutoTest - EBE000407-133 |
      | Category    | Externe                  |
    Then The case is created and I am on alert details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
    And I am on Alert Details Page and I go to attached case
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
      | Reason      | Linked to New Case (auto)                 |
    And I am on Main Menu
    And I am logging out

