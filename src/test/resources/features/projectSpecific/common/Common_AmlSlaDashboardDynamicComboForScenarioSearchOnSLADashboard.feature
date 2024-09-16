@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardDynamicComboForScenarioSearchOnSLADashboard

Feature: [DNBPLATMIG-6263][DASHBOARDS] Dynamic combo selection shall be available for Scenario search field on SLA dashboard

  Background:
    Given I open environment

    @DNBPLATMIG-6263
    Scenario: Dynamic combo selection test
      When I log into application by login: "admin" and password: "password"
      And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
      And I select values: "DS01 - A financial haven transaction|EA09 - Inactive client activation turnover increase" from multi-choice list with name: "FIRST_REASON"
      Then I click button with label: "Search"
      When I click button with text: "View: Alerts List"
      And I open section with text: "Alert Attributes" if it is not opened
      And I select values: "DS01 - A financial haven transaction" from multi-choice list with name: "FIRST_REASON"
      Then I click button with label: "Search"
      And I assert that all values in column: "Detection Scenario" with FieldName: "FIRST_REASON" have expected value: "DS01 - A financial haven transaction" in section name: "Alerts List"