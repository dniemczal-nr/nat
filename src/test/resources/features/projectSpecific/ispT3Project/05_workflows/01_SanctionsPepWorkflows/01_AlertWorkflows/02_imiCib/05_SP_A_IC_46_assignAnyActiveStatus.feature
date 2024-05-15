#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_46 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_46

  #  DEL-07 Chapter: 2.5.3.47
  # TODO check for other users, check for inactive statuses (negative), on new status (negative)
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team

Feature: 05 SP Alert IC Workflows - 46 - Assign on Any active status S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | <status>        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first available alert on All Alerts Page
    And I select key action type: "Assign"
    Then I assert that Alert status is "<status>"
    And I assert that Alert is assigned to "<assignedBy>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"

    Examples:
      | user  | assignedBy  | status                            |
      | admin | System User | Assigned                          |
      | admin | System User | Pending RFI                       |
      | admin | System User | Possible True Hit                 |
      | admin | System User | False Positive                    |
      | admin | System User | Pending                           |
      | admin | System User | Under Investigation L1            |
      | admin | System User | Linked                            |
      | admin | System User | QA Review (WLM SP)                |
      | admin | System User | QA Review (WLM SP) (L2)           |
      | admin | System User | QA Review (WLM SP) (L3)           |
      | admin | System User | To Be Escalated To L2             |
      | admin | System User | To Be Escalated To L2 (S)         |
      | admin | System User | Under Investigation L2            |
      | admin | System User | Block Proposed L2                 |
      | admin | System User | Block Investigation L3            |
      | admin | System User | To Be Escalated To L3             |
      | admin | System User | Under Investigation L3            |
      | admin | System User | To Be Escalated From L1 To L3     |
      | admin | System User | To Be Escalated From L1 To L3 (S) |
