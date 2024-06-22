#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_18 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_18
  #  DEL-07 Chapter: 2.5.3.19
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 18 - Link to New Case an Under Investigation L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Link to a new case an Alert (key action)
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I hove over Key Actions button
    And I select key action type: "Link to New Case"
    #Create case
    And I enter the comment and reason "<reason>" on Action Comment Section and choosing checkbox "<On RCA List>" on Alert Details Page
    And I create a new WLM case with following data and save
      | field             | value              |
      | Name              | NewCaseName        |
      | Description       | NewCaseDescription |
      | Type/Sub-Type     | WLM                |
      | Organization Unit | Group              |
    Then I assert that Workflow completion success message is visible on Confirmation page
    #Navigate back to alert
    And I am going back to current Alert
    And I assert that Alert status is "Linked"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Link to New Case" is present on Alert Audit Log page

    Examples:
      | user                        | lastBy                      | reason                 |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Doubt Present          |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | Alert Must be Reported |

  Scenario Outline: Checking if user without enough permissions cannot link to new case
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
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Link to New Case" action is absent or not clickable

    Examples:
      | user                                     |
      | 0306900871_nm_l1_analyst_maker_1         |
      | 0306900871_nm_l1_local_analyst_maker_1   |
      | 0306900871_nm_l1_analyst_checker_1       |
      | 0306900871_nm_l1_local_analyst_checker_1 |
      | 0306900871_nm_l1_supervisor_1            |
      | 0306900871_nm_l3_aml_officer_1           |
      #TODO | nm Governance21      |
      | 0306900871_aml_compliance_audit_group_1  |
      | 0306900871_nm_qa_team_1                  |
