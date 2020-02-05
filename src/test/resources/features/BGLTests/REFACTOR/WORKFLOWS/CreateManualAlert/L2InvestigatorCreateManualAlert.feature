#mvn clean verify -Dtags="@L2InvestigatorCreateManualAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlert
@L2InvestigatorCreateManualAlert
@EBE000407-173
@BGL
@WORKFLOWS

Feature: L2 Investigator - Create Manual Alert
  Description: L2 Investigator Creates alert manually via My Work->My Alerts->Create Level 2 Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: L2 Investigator - Create Manual Alert - Assert domain options and alert category
    When I log into NetReveal as "demo l2 investigator <Org Unit>"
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

    Examples:
      | Org Unit        |
      | Commercial      |
#      | Merchant        |
#      | Employee        |
#      | Retail Banking  |
#      | Private Banking |

  Scenario Outline: L2 Investigator - Create Manual Alert
    When I log into NetReveal as "demo l2 investigator <Org Unit>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                            |
      | Description   | AutoTest - L2 Investigator - Create Manual Alert |
      | Type/Sub-Type | <Type/Sub-Type>                                  |
      | Score         | 8888                                             |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | status        | Escalated            |
      | assignedTo    | Tech L2 Investigator |
      | Type/Sub-Type | <Type/Sub-Type>      |
      | Org Unit      | <Org Unit>           |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | Comment     | Creating Alert                            |
      | FromStatus  | No Status                                 |
      | ToStatus    | Escalated                                 |
      | PerformedBy | Demo BGL group L2 Investigator <Org Unit> |
      | AssignedTo  | Tech L2 Investigator                      |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
    And I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out

    Examples:
      | Org Unit        | Type/Sub-Type           |
      | Commercial      | UAR - External Triggers |
      | Merchant        | UAR - Escalated BH      |
      | Private Banking | UAR - Other Department  |
      | Retail Banking  | UAR - Spontaneous       |

