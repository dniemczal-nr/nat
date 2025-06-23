#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_31 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_31
Feature: 05 SP Alert OOSH Workflows - 31 - Stop L2 on an Under Investigation L2 S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Stop L2 on an Under Investigation L2 alert (key action) workflow as a user that has the access to it
    When I log in as "0108684_nm_l2_aml_officer_1" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I hove over Key Actions button
    And I select key action type: "Stop L2"
    And I verify the reasons available
      | Confirmed as relevant |
    And I fill the comment, reason, flag "RCA" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Stopped L2"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0108684_nm_l2_aml_officer_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Confirmed as relevant" is present on Alert Audit Log page
    And I assert that following action: "Stop L2" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Stop L2 on an Under Investigation L2 Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Stop L2"
    And I fill the comment, reason, flag "<flag>" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Stopped L2"

    Examples:
      | user                        | flag               |
      | 0108684_nm_l2_aml_officer_1 | RCA                |
      | 0108684_nm_l2_aml_officer_1 | PEP                |
      | 0108684_nm_l2_aml_officer_1 | SANCTIONED         |
      | 0108684_nm_l2_aml_officer_1 | ON OTHER WATCHLIST |

  Scenario Outline: Checking if user without relevant permissions cannot perform Stop L2 on an Under Investigation L2 Alert (key action)
    When I log in as "<user>" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I assert that "Block L2" action is absent or not clickable
    And I assert that "Stop L2" action is absent or not clickable

    Examples:
      | user                                |
      | 0108684_nm_l1_local_a_maker_1    |
      | 0108684_nm_l1_local_a_checker_1  |
      | 0108684_nm_l1_local_supervisor_1 |
      # | 0108684_nm_l2_fiuac_ho_1         |
      | 0108684_aml_com_audit_group_1    |
      | 0108684_nm_qa_team_1             |
      | nm_aml_compliance_audit_group    |
      | nm_governance_2                  |
