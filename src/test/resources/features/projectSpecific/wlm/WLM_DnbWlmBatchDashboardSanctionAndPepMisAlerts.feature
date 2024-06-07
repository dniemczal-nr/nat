@all
@wlm
@P2
@WLM_DnbWlmBatchDashboard

Feature: [WLM][P2][DNBPLATMIG-1344][DNBPLATMIG-2825] DNB WLM Batch Dashboard - Sanction & PEP MIS Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-1344
  @DNBPLATMIG-2825
  Scenario: Veryfing dates
    When I log into application by login: "wlm_batch_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP MIS Alerts" to call screen
    And I select value: "Norway PB" from tokenized list with name: "DNB_WLM_PEPOrganizationUnit_tokenised_dropdown_WLM_Search_PEP_ReportMIS"
    And I select value: "CUST_NO" from tokenized list with name: "DNB_WLM_PEPDataSource_tokenised_dropdown_WLM_Search_PEP_ReportMIS_select_tokenised_chosen"
    And I click button with label: "Submit"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I click button with label: "Clear"
    And I click button with label: "Search"
    Then I see warning containing message: "You must specify CREATE DATE FROM or CREATE DATE TO in this screen."
    When I enter value: "02/06/2040" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I select value: "Unassigned" from dropdown list with name: "ASSIGNMENT_STATUS"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "Real Time" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I select value: "Finland PB" from dropdown list with name: "WW_ORGUNIT_ID"
    And I click button with label: "Search"
    And I click button with label: "Clear"
    And I enter value: "02/06/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Batch" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click button with label: "Clear"
    And I select value: "Batch" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
    And I enter value: "02/06/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Norway Eiendom" from dropdown list with name: "WW_ORGUNIT_ID"
    And I click button with label: "Search"
    And I logout from application