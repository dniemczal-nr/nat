#mvn clean verify -Dtags="@L1CreateManualAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CreateManualAlert
@L1CreateManualAlert
@EBE000407-172
@BGL
@wORKFLOWS

Feature: L1, Create a manual alert (L1)
  Description: L1 Analyst Creates alert manually via My Work->My Alerts->Create Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: L1, Create a manual alert (L1) - assert domain options and alert category
    When I log into NetReveal as "demo l1 analyst <Org Unit>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that domain dropdown does not contain options:
      | CA - Sensitive          |
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR - Other Department  |
      | UAR - Spontaneous       |
    And I assert that domain dropdown contains only options:
      | CA - Non Sensitive |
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
#      | Retail Banking  |
#      | Private Banking |

  Scenario Outline: L1, Create a manual alert (L1)
    When I log into NetReveal as "demo l1 analyst <Org Unit>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | Status        | New                |
      | AssignedTo    | Tech L1 Analyst    |
      | Type/Sub-Type | CA - Non Sensitive |
      | Org Unit      | <Org Unit>       |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert                         |
      | Comment     | Creating Alert                       |
      | FromStatus  | No Status                            |
      | ToStatus    | New                                  |
      | PerformedBy | Demo BGL group L1 Analyst <Org Unit> |
      | AssignedTo  | Tech L1 Analyst                      |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I assert that the alert is correctly displayed on Home Page Sections:
      | New Alerts L1 | Visible |
    And I am on Main Menu
    And I am logging out

    Examples:
      | Org Unit        |
      | Commercial      |
      | Merchant        |
      | Retail Banking  |
      | Private Banking |