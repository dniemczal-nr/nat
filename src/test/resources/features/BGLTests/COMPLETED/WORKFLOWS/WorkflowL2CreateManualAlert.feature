#mvn clean verify -Dtags="@L2InvestigatorCreateManualAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlert
@L2InvestigatorCreateManualAlert
@EBE000407-173
@BGL
@WORKFLOWS

Feature: Workflow: Create a manual alert (L2)
  Description: L2 Investigator creates alert manually via My Work->My Alerts->Create Level 2 Alert

  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator - Create Manual Alert - Assert domain options and alert category
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that domain dropdown does not contain options:
      | CA - Non Sensitive |
      | CA - Sensitive     |
    And I assert that domain dropdown contains only options:
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR - Other Department  |
      | UAR - Spontaneous       |
    And I assert that there are 11 options on the Alert Category drop down list BGL Create Alert Page
    And I assert that following options are visible on the Alert Category drop down list BGL Create Alert Page:
      | Autorités      |
      | CAF            |
      | Délit d’initié |
      | EER            |
      | Externe        |
      | Faux billets   |
      | Métiers        |
      | Norkom         |
      | Révision       |
      | SDC            |
      | Sanctions      |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Create Manual Alert
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                            |
      | Description   | AutoTest - L2 Investigator - Create Manual Alert |
      | Type/Sub-Type | UAR - Other Department                           |
      | Score         | 8888                                             |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | status        | Escalated              |
      | assignedTo    | Tech L2 Investigator   |
      | Type/Sub-Type | UAR - Other Department |
      | Org Unit      | Commercial             |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | Comment     | Creating Alert                            |
      | FromStatus  | No Status                                 |
      | ToStatus    | Escalated                                 |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | AssignedTo  | Tech L2 Investigator                      |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
    And I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out


