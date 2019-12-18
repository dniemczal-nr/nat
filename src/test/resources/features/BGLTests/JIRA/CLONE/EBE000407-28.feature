#mvn clean verify -Dtags="@EBE000407-28" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-28
@BGL
@FORTIS_CLONE
@todo
  #todo: wkow: do weryfikacji i poprawki

Feature: Audit log check after alert creation - Flag addition
  Create manual alert and assert that Rapat/TF/Priority flags and Priority Status are visible in audit log

  Background:
    Given I open NetReveal Environment

  Scenario: Create manual alert and check audit log flags and priority info
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                         |
      | Description   | EBE000407-28 - AutoTest - Create Manual Alert |
      | Score         | 8888                                          |
      | Priority Flag | Yes                                           |
      | Rapat Flag    | Yes                                           |
      | TF Flag       | Yes                                           |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                        |
      | PerformedBy | Demo L2 Investigator                   |
      | Comment     | Priority Flag was added with value: Y. |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                     |
      | PerformedBy | Demo L2 Investigator                |
      | Comment     | Rapat Flag was added with value: Y. |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                  |
      | PerformedBy | Demo L2 Investigator             |
      | Comment     | TF Flag was added with value: Y. |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                                   |
      | PerformedBy | Demo L2 Investigator                              |
      | Comment     | Workflow rule: Update alert priority to Very High |
    And I am on Main Menu
    And I am logging out
