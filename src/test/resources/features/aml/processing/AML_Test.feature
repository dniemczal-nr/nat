@ignore
@REVIEW_ME
@all
@common
@P2
@Test8
Feature: [AML][P2] Processing - Test

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Test
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with part of label: "Matches (2) for Alert"
    And I click popup with hint: "PEP Exclusion List", in row: "1" in field "cell_DNB_WLM_ExcludeList_update_RealTime" in section id: "DNB_ListMatches"


    And I select value: "Not PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID" in popup section
    And I select value: "Same person" from dropdown list with name: "CATEGORY" in popup section
    And I select value: "Test" from dropdown list with name: "COMMENT" in popup section
    And I click button with label: "Exclude" in popup section
    And I logout from application




