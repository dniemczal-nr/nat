#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_19 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_19
  #  DEL-07 Chapter: 2.5.3.20
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 19 - Link to existing case an Under Investigation L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment


  Scenario: Prepare the case to be linked
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value              |
      | Name              | NewCaseName        |
      | Description       | NewCaseDescription |
      | Type/Sub-Type     | Sanctions & PEP    |
      | Organization Unit | ISP-Madrid         |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation L2" on Case Details Page


  Scenario Outline: Checking if user with permissions can 'Link to Existing Case' 'Under Investigation L2' Alerts as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I hove over Key Actions button
    And I select key action "Link to Existing Case" on Alert Details Page
    And I am searching for all Cases in status "Under Investigation L2" and type "Sanctions & PEP" on All Cases Page
    And I select the first available case on search for cases worfkflow screen
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    #And I continue linking to existing Case with "<reason>" reason and "stay on this alert" on Alert Details Page
    And I am going back to current Alert
    Then I assert that Alert status is "Linked" on Alert Details Page
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Link to Existing Case" is present on Alert Audit Log page

    Examples:
      | user                     | lastBy                   | reason               |
      | 0100871_nm_l2_fiuac_ho_1 | 0100871_nm_l2_fiuac_ho_1 | Regrouping of Alerts |


  Scenario Outline: Checking if user without enough permissions cannot link to existing case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I assert that "Link to Existing Case" action is absent or not clickable

    Examples:
      | user                            |
      | 0100871_nm_l1_analyst_maker_1   |
      | 0100871_nm_l1_local_a_maker_1   |
      | 0100871_nm_l1_analyst_checker_1 |
      | 0100871_nm_l1_local_a_checker_1 |
      | 0100871_nm_l1_supervisor_1      |
      | 0100871_nm_l3_aml_officer_1     |
      | nm_governance_2                 |
      | 0100871_aml_com_audit_group_1   |
      | 0100871_nm_qa_team_1            |
