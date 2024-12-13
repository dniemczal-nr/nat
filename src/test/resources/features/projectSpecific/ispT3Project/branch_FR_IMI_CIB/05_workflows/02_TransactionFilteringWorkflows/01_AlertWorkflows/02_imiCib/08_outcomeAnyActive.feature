#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_08 -Dbrowser=chrome -Dapplication.environment=QA1 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_08
#  DEL-07 Chapter: 3.4.3.8
# Can be done by TF L1 Analyst Maker

Feature: 05 TF Alert IC Workflows - 08 - Outcome on any active TF alert

    Background:
        Given I open NetReveal Environment

    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_smoke
    @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
    Scenario: Testing outcome evaluation on any active status alert as admin (permissionless)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I change search view to "Generic" on All Alerts Page
        And I am providing and submitting a search criteria on All Alerts:
            | field           | value                 |
            | Type/Sub-Type   | Transaction Filtering |
            | Alert ID        | WS%                   |
            | Date From       | 01/01/2000            |
            | Active/Inactive | Active                |
            | Status          | New                   |
        And I select the first not locked alert on All Alerts Page
        And I select all checkboxes in All Matches tab on Alert Details Page
        And I perform an Outcome action in All Matches tab on Alert Details Page
        And I select "(01)" as Outcome in Outcome Window on Alert Details Page
        And I fill and remember Comment on Alert Details Page
        And I click save in Outcome Window on Alert Details Page
        Then I assert that Alert status is "New"
        And I assert that Workflow completion success message is visible on Alert Details Page

  @ISPT3_branch_FR_IMI_CIB_05_workflows_02_TFWorkflows_01_AlertWorkflows_02_imiCib_full
  Scenario Outline: Testing the Outcome action workflow for users with permissions on various active statuses (permission and initial status test)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Alert ID        | WS%                   |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | <status>              |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "<status>"

    Examples:
      | user                             | status                    |
      | 0108684_tf_l1_analyst_maker_1    | New                       |
      | 0108684_tf_l1_analyst_checker_1  | Assigned                  |
      | 0108684_tf_l2_fiuac_ho_maker_1   | Possible True Hit         |
      | 0108684_tf_l2_fiuac_ho_checker_1 | False Positive            |
      | 0108684_tf_l1_analyst_maker_1    | Pending                   |
      | 0108684_tf_l1_analyst_checker_1  | Under Investigation L1    |
      | 0108684_tf_l2_fiuac_ho_maker_1   | QA Review (WLM TF)        |
      | 0108684_tf_l1_supervisor_1       | QA Review (WLM TF) (M)    |
      | 0108684_tf_l2_fiuac_ho_checker_1 | QA Review (WLM TF) (L2)   |
      | 0108684_tf_l2_fiuac_ho_checker_1 | To Be Escalated To L2     |
      | 0108684_tf_l2_fiuac_ho_checker_1 | To Be Escalated To L2 (S) |
      | 0108684_tf_l2_fiuac_ho_checker_1 | Under Investigation L2    |
      | 0108684_tf_l2_fiuac_ho_checker_1 | Block Proposed L2 (M)     |
      | 0108684_tf_l2_fiuac_ho_checker_1 | Block Investigation L2    |
      | 0108684_tf_l2_fiuac_ho_checker_1 | Release Proposed L2 (M)   |
