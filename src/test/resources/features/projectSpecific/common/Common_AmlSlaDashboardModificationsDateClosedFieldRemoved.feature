@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsDateClosedFieldRemoved
@MStag
Feature: [DNBPLATMIG-6299][SLA DASHBOARD] Remove Date closed column from table displayed under charts section

  @DNBPLATMIG-6299
  Scenario: Dashboard verification
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    Then I do not see column with name: "Date closed"