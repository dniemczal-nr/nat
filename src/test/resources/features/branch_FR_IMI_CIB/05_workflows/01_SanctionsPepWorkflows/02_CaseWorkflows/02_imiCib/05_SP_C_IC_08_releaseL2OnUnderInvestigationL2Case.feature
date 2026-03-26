#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_08
  #  DEL-07 Chapter: 2.6.3.8
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 08 - Release L2 for a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if the user with permissions can release a case
    When I log into NetReveal as "0100871_nm_l2_fiuac_ho_1"
    And I click on menu button
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L2 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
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
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Released L2" on Case Details Page

  Scenario Outline: Checking if the user with insufficient permissions cannot assign a case
    When I log into NetReveal as "<user>"
    And I click on menu button
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L2 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that "Release L2" action is absent or not clickable

    Examples:
      | user                          |
      | 0100871_nm_l3_aml_officer_1   |
      | nm_governance_2               |
      | 0100871_aml_com_audit_group_1 |
      | 0100871_nm_qa_team_1          |
