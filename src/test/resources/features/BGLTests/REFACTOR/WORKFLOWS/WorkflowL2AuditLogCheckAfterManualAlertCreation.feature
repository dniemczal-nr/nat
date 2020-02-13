#mvn clean verify -Dtags="@AuditLogCheckAfterManualAlertCreationPriorityFlagTfFlagPriorityProperty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AuditLogCheckAfterManualAlertCreationPriorityFlagTfFlagPriorityProperty
@EBE000407-28
@BGL
@FORTIS_CLONE
@WORKFLOWS
@FLAGS

Feature: Workflows: L2 audit log check after manual alert creation - priority flag, tf flag, priority property update

  Background:
    Given I open NetReveal Environment

  Scenario: Create manual alert and check audit log flags and priority property
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                         |
      | Description   | EBE000407-28 - AutoTest - Create Manual Alert |
      | Score         | 8888                                          |
      | Priority Flag | Yes                                           |
      | TF Flag       | Yes                                           |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | Priority Flag | Yes       |
      | TF Flag       | Yes       |
      | Priority      | Very High |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Comment     | Priority Flag was added with value: Y.    |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | Comment     | TF Flag was added with value: Y.          |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                                   |
      | PerformedBy | Demo BGL group L2 Investigator Commercial         |
      | Comment     | Workflow rule: Update alert priority to Very High |
    And I am on Main Menu
    And I am logging out



