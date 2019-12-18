#mvn clean verify -Dtags="@L2GetNextAlertFunctionality" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2GetNextAlertFunctionality
@EBE000407-174
@EBE000407-118
@BGL
@WORKFLOWS
@todo
  #todo: lw0: sprawdzić czy działa / poprawić - czy to ma sens teraz z GET NEXT AERT czy trzeba z mienić logikę?

Feature: L2 Investigator clicks MyWork>Get Next Alert L2
  Description: The GET NEXT functionality at Level 2

  Background:
    Given I open NetReveal Environment

  Scenario: Check GET NEXT button functionality at level 2
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I get ID of the first alert from the list
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert L2"
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

  Scenario: Check GET NEXT button functionality at level 2
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I get ID of the first alert from the list
    And I click Get Next Alert Button
    Then I am on Alert Details Page and I check the alert ID
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Get Next Alert                            |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out

