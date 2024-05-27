#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_C_IC_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_03
  #  DEL-07 Chapter: 2.6.3.3
  # Can be done by NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team
Feature: 05 SP Case IC Workflows - 03 - Assign S&P Cases functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can assign cases (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "<assignToUser>" (mass action) with reason "<reason>" on All Cases Page
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that Case status is "<status>" on Case Details Page
    And I assert that WLM Case Reason value is: "<reason>"
    And I assert that Case is Assigned to "<assignToUser>" on Case Details Page
    And I assert that Case is Assigned by "<currentUser>" on Case Details Page

    Examples:
      | user            | status                 | assignToUser    | reason                           | currentUser     |
      | nmL2FiuacHo1    | Under Investigation L2 | nmL2FiuacHo2    | Case Officer absent              | nmL2FiuacHo1    |
      | nmL3AmlOfficer1 | Pending RFI            | nmL3AmlOfficer2 | Case officer left                | nmL3AmlOfficer1 |
      | nmQaTeam1       | Block Proposed L2      | nmQaTeam2       | Case officer return from absence | nmQaTeam1       |
      | nmL2FiuacHo1    | Block Investigation L3 | nmL2FiuacHo2    | Change in responsibility         | nmL2FiuacHo1    |
      | nmL2FiuacHo1    | Case QA                | nmL2FiuacHo2    | Case officer left                | nmL2FiuacHo1    |
      | nmL2FiuacHo1    | To Be Escalated To L3  | nmL2FiuacHo2    | Case officer return from absence | nmL2FiuacHo1    |
      | nmL2FiuacHo1    | Under Investigation L3 | nmL2FiuacHo2    | Change in responsibility         | nmL2FiuacHo1    |






