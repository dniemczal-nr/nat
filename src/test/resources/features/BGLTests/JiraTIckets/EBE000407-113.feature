#mvn clean verify -Dtags="@EBE000407-113" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-113
@BGL
@WORKFLOWS
@FORTIS_CLONE
@todo
  #todo: lw0: spradzić czy działa i poprawić - to jest kopia dla jednego z WF więc prawdopodinbe do wywalenia

Feature: EBE000407-113
  Description: Defect: the column “Assigned to” in the audit log is not correct when performing the action “escalate”

  Background:
    Given I open NetReveal Environment

  Scenario: Create manual alert and check audit log flags and priority info
    When I log into NetReveal as "Demo L1 Analyst Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "CUST*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Detail Page and I click Escalate button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Deemed suspicious by Level 1 |
      | Comment | AutoTest EBE000407-113       |
    Then I am on Alert Details Page and I see success label
    And I assert that new alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Escalate                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | ToStatus    | Escalated                            |
      | AssignedTo  | Tech L2 Investigator                 |
    And I am on Main Menu
    And I am logging out