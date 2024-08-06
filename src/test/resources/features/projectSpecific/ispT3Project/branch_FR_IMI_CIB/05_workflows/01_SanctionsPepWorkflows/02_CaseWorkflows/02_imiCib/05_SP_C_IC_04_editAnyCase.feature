#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_04
  #  DEL-07 Chapter: 2.6.3.4
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 04 - Edit a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<user>" with permissions can Edit a Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I assert that Case status is "<status>" on Case Details Page
    When I edit and save Case Name, Description, Risk, OrgUnit and Alternative Identifier on the Case Details Page with following data:
      | field             | value           |
      | Name              | TF_TC           |
      | Description       | New description |
      | Risk              | High            |
      | Organization Unit | South America   |
    And I click on Audit button on Case Details Page
    Then I assert that Case status is "<status>" on Case Details Page
    And I assert that case edition record is present in the Audit Log on Case Log page

    Examples:
      | user                     | status                 |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L2 |
      | 0100871_nm_l2_fiuac_ho_1 | Pending RFI            |
      | 0100871_nm_l2_fiuac_ho_1 | Block Proposed L2      |
      | 0100871_nm_l2_fiuac_ho_1 | Block Investigation L3 |
      | 0100871_nm_l2_fiuac_ho_1 | Case QA                |
      | 0100871_nm_l2_fiuac_ho_1 | To Be Escalated To L3  |
      | 0100871_nm_l2_fiuac_ho_1 | Under Investigation L3 |






