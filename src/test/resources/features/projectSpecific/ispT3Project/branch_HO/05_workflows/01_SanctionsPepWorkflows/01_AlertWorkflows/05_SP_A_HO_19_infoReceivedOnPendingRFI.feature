#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_05_workflows_01_S1anctionsPepWorkflows_01_AlertWorkflows_19 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_HO_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_19
  # DEL-07 Chapter: 2.3.3.27
  # Can be done by NM L1 Analyst Maker???
Feature: 05 SP Alert HO Workflows - 19 - Info Received on Pending RFI S&P alert (key action)

  Background:
    Given I open NetReveal Environment


  Scenario: Testing the Info Received on a Pending RFI (key action) workflow as a user that has the access to it
    #TODO - users!
    When I log into NetReveal as "0101800_nm_l1_analyst_maker_1"
    And I read the alert ID from the file "requestInfoMain.txt"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Info Received"
    And I verify the reasons available
      | Information Received |
    And I fill the comment, reason and hit save on "Information Received" and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0101800_nm_l1_analyst_maker_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Information Received" is present on Alert Audit Log page
    And I assert that following action: "Info Received" is present on Alert Audit Log page


  Scenario Outline: Checking if user with relevant permissions can perform Info Received on a Pending RFI Alert (key action)
    When I log into NetReveal as "<user>"
    And I read the alert ID from the file "<filename>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I select key action type: "Info Received"
    And I assert that following reason: "Information Received" is present on Alert Audit Log page
    Then I assert that Alert status is "<status>"

    Examples:
    # Expected user, expected status
      | user                          | status                    | filename                  |
      | 0101800_nm_l1_local_a_maker_1 | New                       | New1.txt                  |
      | 0101800_nm_l1_analyst_maker_1 | Assigned                  | Assigned1.txt             |
      | 0101800_nm_l1_local_a_maker_1 | Possible True Hit         | PossibleTrueHit1.txt      |
      | 0101800_nm_l1_local_a_maker_1 | False Positive            | FalsePositive1.txt        |
      | 0101800_nm_l1_local_a_maker_1 | Pending                   | Pending1.txt              |
      | 0101800_nm_l1_local_a_maker_1 | Under Investigation L1    | UnderInvestigationL11.txt |
      | 0101800_nm_l1_local_a_maker_1 | Linked                    | Linked1.txt               |
      | 0101800_nm_l1_local_a_maker_1 | QA Review (WLM SP)        | QAReviewWLMSP1.txt        |
      | 0101800_nm_l1_local_a_maker_1 | QA Review (WLM SP) (M)    | QAReviewWLMSPM1.txt       |
      | 0101800_nm_l1_local_a_maker_1 | QA Review (WLM SP) (L2)   | QAReviewWLMSPL21.txt      |
      | 0101800_nm_l1_local_a_maker_1 | Possible True Hit L1      | PossibleTrueHitL1.txt     |
      | 0101800_nm_l1_local_a_maker_1 | To Be Escalated to L2 (S) | ToBeEscalatedtoL2S1.txt   |
      | 0101800_nm_l1_local_a_maker_1 | Under Investigation L2    | UnderInvestigationL21.txt |


  Scenario Outline: Checking if user without relevant permissions cannot perform Info Received on a Linked Alert (key action)
    When I log into NetReveal as "<user>"
    And I read the alert ID from the file "New2.txt"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that "Info Received" action is absent or not clickable

    Examples:
      | user                            |
      | 0101800_nm_l1_analyst_checker_1 |
      | 0101800_nm_l1_local_a_checker_1 |
      | 0101800_nm_l1_supervisor_1      |
      | 0101800_nm_l2_fiuac_ho_1        |
      | 0101800_aml_com_audit_group_1   |
      | 0101800_nm_qa_team_1            |
      | nm_governance_2                 |