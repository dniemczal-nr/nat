#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_18 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_18
  # DEL-07 Chapter: 2.3.3.26
  # Can be done by NM L1 Analyst Maker, Checker, Supervisor, L2 FIUAC HO
Feature: 05 SP Alert HO Workflows - 18 - Request information on any active S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Request info on an active alert (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Request Info"
    And I verify the reasons available
      | Further Information Required |
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    Then I assert that Alert status is "Pending RFI"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I save the alert ID in the file "requestInfoMain.txt"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Further Information Required" is present on Alert Audit Log page
    And I assert that following action: "Request Info" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Request info on an active Alert (key action)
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
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Request Info"
    And I assert that following reason: "Further Information Required" is present on Alert Audit Log page
    Then I assert that Alert status is "Pending RFI"
    And I save the alert ID in the file "<filename>"

    Examples:
    # Expected user, expected status
      | user                            | status                    | filename                  |
      | 0101800_nm_l1_analyst_maker_1   | New                       | New1.txt                  |
      | 0101800_nm_l1_analyst_checker_1 | New                       | New2.txt                  |
      | 0101800_nm_l1_supervisor_1      | Assigned                  | Assigned1.txt             |
      | 0101800_nm_l2_fiuac_ho_1        | Possible True Hit         | PossibleTrueHit1.txt      |
      | 0101800_nm_l1_analyst_maker_1   | False Positive            | FalsePositive1.txt        |
      | 0101800_nm_l1_analyst_maker_1   | Pending                   | Pending1.txt              |
      | 0101800_nm_l1_analyst_maker_1   | Under Investigation L1    | UnderInvestigationL11.txt |
      | 0101800_nm_l1_analyst_maker_1   | Linked                    | Linked1.txt               |
      | 0101800_nm_l1_analyst_maker_1   | QA Review (WLM SP)        | QAReviewWLMSP1.txt        |
      | 0101800_nm_l1_analyst_maker_1   | QA Review (WLM SP) (M)    | QAReviewWLMSPM1.txt       |
      | 0101800_nm_l1_analyst_maker_1   | QA Review (WLM SP) (L2)   | QAReviewWLMSPL21.txt      |
      | 0101800_nm_l1_analyst_maker_1   | Possible True Hit L1      | PossibleTrueHitL1.txt     |
      | 0101800_nm_l1_analyst_maker_1   | To Be Escalated to L2 (S) | ToBeEscalatedtoL2S1.txt   |
      | 0101800_nm_l1_analyst_maker_1   | Under Investigation L2    | UnderInvestigationL21.txt |


  Scenario Outline: Checking if user without relevant permissions or from the incorrect status cannot perform Unlink on a Linked Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | <active>        |
      | Status          | <status>        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Request Info" action is absent or not clickable

    Examples:
      | user                            | status                    | active   |
      # Expected user, status not expected
      | 0101800_nm_l1_analyst_maker_1   | Pending RFI               | Active   |
      | 0101800_nm_l1_analyst_checker_1 | Released L1               | Inactive |
      | 0101800_nm_l1_supervisor_1      | Released L1 (M)           | Inactive |
      | 0101800_nm_l2_fiuac_ho_1        | Released L1 (S)           | Inactive |
      | 0101800_nm_l1_analyst_maker_1   | Linked - Released L2      | Inactive |
      | 0101800_nm_l1_analyst_maker_1   | Linked - Blocked L2       | Inactive |
      | 0101800_nm_l1_analyst_checker_1 | Released L2               | Inactive |
      | 0101800_nm_l1_supervisor_1      | Blocked L2                | Inactive |
      | 0101800_nm_l2_fiuac_ho_1        | Blocked L1 (M)            | Inactive |
      # Unexpeded user, expected status
      | 0101800_nm_qa_team_1            | New                       | Active   |
      | 0101800_nm_qa_team_1            | Assigned                  | Active   |
      | 0101800_nm_qa_team_1            | Possible True Hit         | Active   |
      | 0101800_nm_qa_team_1            | False Positive            | Active   |
      | 0101800_aml_com_audit_group_1   | Pending                   | Active   |
      | 0101800_nm_qa_team_1            | Under Investigation L1    | Active   |
      | nm_governance_2                 | Linked                    | Active   |
      | nm_governance_2                 | QA Review (WLM SP)        | Active   |
      | nm_governance_2                 | QA Review (WLM SP) (M)    | Active   |
      | nm_governance_2                 | QA Review (WLM SP) (L2)   | Active   |
      | nm_governance_2                 | Possible True Hit L1      | Active   |
      | nm_governance_2                 | To Be Escalated to L2 (S) | Active   |
      | nm_governance_2                 | Under Investigation L2    | Active   |