#mvn clean verify -Dtags="@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2
@EBE000407-sth12
@BGL
@WORKFLOWS


Feature: L2 Investigator,  assign to me external alert and check type/sub-type

  Background:
    Given I open NetReveal Environment
    And I find in database alert:
      | Assigned to | Tech L2 Investigator |
      | Org Unit    | Commercial           |
      | Source      | External             |
      | Status      | Escalated            |

  Scenario: L2 Investigator, assign to me and check properties
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I am on All Alerts Page and I select the first non locked alert from the list
    And I assert that the alert properties are correct:
      | status        | Escalated            |
      | type/sub-type | UAR - Escalated BH   |
      | assigned to   | Tech L2 Investigator |
    When I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out
