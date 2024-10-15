#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_27 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_27
Feature: 05 SP Alert OOSH Workflows - 27 - Info Received on Pending RFI S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Info Received on a Pending RFI (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0108684_nm_l2_aml_officer_1"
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
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0108684_nm_l2_aml_officer_1"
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
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "<status>"

    Examples:
    # Expected user, expected status
      | user                             | status                    | filename                  |
      | 0108684_nm_l1_local_a_checker_1  | New                       | New1.txt                  |
      | 0108684_nm_l1_local_supervisor_1 | Assigned                  | Assigned1.txt             |
      | 0108684_nm_l2_aml_officer_1      | Possible True Hit         | PossibleTrueHit1.txt      |
      | nm_governance_2                  | False Positive            | FalsePositive1.txt        |
      | 0108684_aml_com_audit_group_1    | Pending                   | Pending1.txt              |
      | nm_aml_compliance_audit_group    | Pending                   | Pending2.txt              |
      | 0108684_nm_qa_team_1             | Under Investigation L1    | UnderInvestigationL11.txt |
      | 0108684_nm_l1_local_a_maker_1    | Linked                    | Linked1.txt               |
      | 0108684_nm_l1_local_a_maker_1    | QA Review (WLM SP)        | QAReviewWLMSP1.txt        |
      | 0108684_nm_l1_local_a_maker_1    | QA Review (WLM SP) (L2)   | QAReviewWLMSPL21.txt      |
      | 0108684_nm_l1_local_a_maker_1    | To Be Escalated To L2     | ToBeEscalatedtoL21.txt    |
      | 0108684_nm_l1_local_a_maker_1    | To Be Escalated To L2 (S) | ToBeEscalatedtoL2S1.txt   |
      | 0108684_nm_l1_local_a_maker_1    | Under Investigation L2    | UnderInvestigationL21.txt |
  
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
      | 0108684_nm_l1_analyst_maker_1   | 
      | 0108684_nm_l1_analyst_checker_1 | 
      | 0108684_nm_l1_supervisor_1      | 
      | 0108684_nm_l2_fiuac_ho_1        | 
      | 0108684_nm_l3_aml_officer_1     | 
