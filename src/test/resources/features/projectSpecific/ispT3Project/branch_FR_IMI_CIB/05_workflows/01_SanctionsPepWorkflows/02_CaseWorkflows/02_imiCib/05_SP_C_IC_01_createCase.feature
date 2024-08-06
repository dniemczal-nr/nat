#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_02_CaseWorkflows_02_imiCib_01
  #  DEL-07 Chapter: 2.6.3.1
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 01 - Create a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user "<user>" with permissions can create a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                |
      | Name              | Create WLM Case Test |
      | Description       | Create Case WLM      |
      | Type/Sub-Type     | Sanctions & PEP      |
      | Organization Unit | Group                |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation L2" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                     |
      | 0100871_nm_l2_fiuac_ho_1 |
