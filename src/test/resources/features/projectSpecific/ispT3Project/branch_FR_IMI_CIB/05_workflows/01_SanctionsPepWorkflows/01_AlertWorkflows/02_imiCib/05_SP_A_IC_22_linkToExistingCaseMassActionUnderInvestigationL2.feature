#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_22 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib
@ISPT3_branch_FR_IMI_CIB_05_workflows_01_SanctionsPepWorkflows_01_AlertWorkflows_02_imiCib_22
  #  DEL-07 Chapter: 2.5.3.23
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 22 - Link to existing case mass action on an Under Investigation L2 S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare the case to be linked
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                |
      | Name              | Create WLM Case Test |
      | Description       | Create Case WLM      |
      | Type/Sub-Type     | Sanctions & PEP      |
      | Organization Unit | Group                |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

  Scenario Outline: Checking if user with permissions can link to existing case an Alert (mass action)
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
    And I select and remember multiple available checkbox on All Alerts Page
    And I hove over Key Actions button
    And I select key action "Link to Existing Case" on Alert Details Page
    And I am searching for all Cases in status "Under Investigation L2" and type "WLM" on All Cases Page
    And I continue linking to existing Case with "<reason>" reason and "stay on this alert" on Alert Details Page
    And I am going back to current Alert
    And I enter the comment on Action Comment Section and choosing checkbox "On RCA List" on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the first remembered alert on All alerts screen and open it
    And I assert that Alert status is "Linked"
    And I assert that the assignee did not change if the alert was assigned already
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Link to Existing Case" is present on Alert Audit Log page
    And I assert that the last updated by field is filled with "<lastBy>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search for the second remembered alert on All alerts screen and open it
    Then I assert that Alert status is "Linked"
    And I assert that the second alert's assignee did not change if the alert was assigned already
    And I go to audit log on WLM alert
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following action: "Link to Existing Case" is present on Alert Audit Log page
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user                     | lastBy                   | reason               |
      | 0100871_nm_l2_fiuac_ho_1 | 0100871_nm_l2_fiuac_ho_1 | Regrouping of Alerts |
      | 0100871_nm_l2_fiuac_ho_1 | 0100871_nm_l2_fiuac_ho_1 | Doubt Present        |
