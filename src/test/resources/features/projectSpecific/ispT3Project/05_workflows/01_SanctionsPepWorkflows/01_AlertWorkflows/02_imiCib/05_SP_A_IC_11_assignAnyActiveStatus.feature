#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_11 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_11

  #  DEL-07 Chapter: 2.5.3.47
  # TODO check for other users, check for inactive statuses (negative), on new status (negative)
  # Can be done by NM L1 Analyst Maker, NM L1 Analyst Checker, NM L1 Supervisor, NM L2 FIUAC HO, NM L3 AML Officer, NM QA Team

Feature: 05 SP Alert IC Workflows - 11 - Assign on Any active status S&P alert functionality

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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "Investigation Needed" and Comment screen
    Then I assert that Alert status is "<status>"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Investigation Needed" is present on Alert Audit Log page
    And I assert that following action: "Assign" is present on Alert Audit Log page

    Examples:
      | user                                     | assignedBy                               | status                            | assignToUser        |
      | 0306900871_nm_l1_local_analyst_maker_1   | 0306900871_nm_l1_local_analyst_maker_1   | Assigned                          | nmL1AnalystMaker2   |
      | 0306900871_nm_l1_local_analyst_checker_1 | 0306900871_nm_l1_local_analyst_checker_1 | Pending RFI                       | nmL1AnalystChecker2 |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | Possible True Hit                 | nmL1Supervisor2     |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | False Positive                    | nmL2FiuacHo2        |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | Pending                           | nmL3AmlOfficer2     |
      | 0306900871_nm_qa_team_1                  | 0306900871_nm_qa_team_1                  | Under Investigation L1            | nmQaTeam2           |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | Linked                            | nmL1AnalystMaker2   |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | QA Review (WLM SP)                | nmL1AnalystChecker2 |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | QA Review (WLM SP) (L2)           | nmL1Supervisor2     |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | QA Review (WLM SP) (L3)           | nmL2FiuacHo2        |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | To Be Escalated To L2             | nmL3AmlOfficer2     |
      | 0306900871_nm_qa_team_1                  | 0306900871_nm_qa_team_1                  | To Be Escalated To L2 (S)         | nmQaTeam2           |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | Under Investigation L2            | nmL1AnalystMaker2   |
      | 0306900871_nm_l1_analyst_checker_1       | 0306900871_nm_l1_analyst_checker_1       | Block Proposed L2                 | nmL1AnalystChecker2 |
      | 0306900871_nm_l1_supervisor_1            | 0306900871_nm_l1_supervisor_1            | Block Investigation L3            | nmL1Supervisor2     |
      | 0306900871_nm_l2_fiuac_ho_1              | 0306900871_nm_l2_fiuac_ho_1              | To Be Escalated To L3             | nmL2FiuacHo2        |
      | 0306900871_nm_l3_aml_officer_1           | 0306900871_nm_l3_aml_officer_1           | Under Investigation L3            | nmL3AmlOfficer2     |
      | 0306900871_nm_qa_team_1                  | 0306900871_nm_qa_team_1                  | To Be Escalated From L1 To L3     | nmQaTeam2           |
      | 0306900871_nm_l1_analyst_maker_1         | 0306900871_nm_l1_analyst_maker_1         | To Be Escalated From L1 To L3 (S) | nmL1AnalystMaker2   |
