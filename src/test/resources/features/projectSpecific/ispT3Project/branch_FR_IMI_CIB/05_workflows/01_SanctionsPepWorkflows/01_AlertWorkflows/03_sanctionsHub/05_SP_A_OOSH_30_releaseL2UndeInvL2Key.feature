#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_03_oosh_30 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@T3Workflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows
@ISPT3_branch_OOSH_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_30
Feature: Release L2 on an Under Investigation L2 S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario: Testing the Release L2 on an Under Investigation L2 alert (key action) workflow as a user that has the access to it
    When I log into NetReveal as "0108684_nm_l2_aml_officer_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Release L2"
    And I verify the reasons available
      | Recipient Not identified            |
      | Client Not Identified               |
      | Origin of Funds Not Identified      |
      | Destination of Funds Not Identified |
      | No Economic Justification           |
      | Schema Not Identified               |
      | Recipient Identified                |
      | Client Identified                   |
      | Origin of Funds Identified          |
      | Destination of Funds Identified     |
      | Economic Justification              |
      | Schema Identified                   |
      | Other                               |
    And I fill the comment, reason and hit save on "Recipient Not identified" and Comment screen
    Then I assert that Alert status is "Released L2"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "0108684_nm_l2_aml_officer_1"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "Recipient Not identified" is present on Alert Audit Log page
    And I assert that following action: "Release L2" is present on Alert Audit Log page

  Scenario Outline: Checking if user with relevant permissions can perform Release L2 on an Under Investigation L2 Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Release L2"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L2"

    Examples:
      | user                        |
      | 0108684_nm_l2_aml_officer_1 |

  Scenario Outline: Checking if user without relevant permissions cannot perform Release L2 on an Under Investigation L1 Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Release L2" action is absent or not clickable

    Examples:
      | user                             |
      | 0108684_nm_l1_analyst_maker_1    |
      | 0108684_nm_l1_analyst_checker_1  |
      | 0108684_nm_l1_local_a_maker_1    |
      | 0108684_nm_l1_local_a_checker_1  |
      | 0108684_nm_l1_supervisor_1       |
      | 0108684_nm_l1_local_supervisor_1 |
      | 0108684_nm_l2_fiuac_ho_1         |
      | 0108684_nm_l3_aml_officer_1      |
      | 0108684_aml_com_audit_group_1    |
      | 0108684_nm_qa_team_1             |
      | nm_aml_compliance_audit_group    |
      | nm_governance_2                  |