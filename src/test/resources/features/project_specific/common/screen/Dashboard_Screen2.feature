@all
@common
@P2
@DashboardScreen
Feature: [Dashboard][P2] Dashboard Screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3644
  Scenario: [AC S7][DNBPLATMIG-3644] Dashboard screen performance is too slow - WLM Transaction Filtering MIS
    When I select menu option: "Dashboards->WLM - Transaction Filtering MIS" to call screen
    And I enter value: "04/07/2020" to text field: "AT_TXN_UPDATE_DATE_FROM"
    And I select current date for field: "Alert Date Between To Calendar Control"
    And I click button with label: "Submit"
    Then I see warning containing message: "The allowed difference between Alert Date Between From and To dates is exceeded. Check Search Help."
    And I logout from application

  @DNBPLATMIG-3432
  Scenario: [AC S7][DNBPLATMIG-3432] More historic data available in Cases Dashboard
    When I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I click button with label: "Search"
    Then I do not see warning containing message: " "
    When I click button with label: "Clear"
    And I click button with label: "Search"
    Then I do not see warning containing message: " "
    When I click button with label: "Clear"
    And I enter value: "19/04/2018" to text field: "CREATION_DATE_FROM"
    And I enter value: "19/04/2022" to text field: "CREATION_DATE_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: " "
    When I click button with label: "Clear"
    And I enter value: "19/04/2018" to text field: "CREATION_DATE_FROM"
    And I click button with label: "Search"
    Then I do not see warning containing message: " "
    When I click button with label: "Clear"
    And I enter value: "19/04/2022" to text field: "CREATION_DATE_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: " "
    And I logout from application

  @DNBPLATMIG-3400
  Scenario: [AC S7][DNBPLATMIG-3400] Graph Name is not correct on WLM-Sanctions & PEP MIS Dashboard as implemented as per DNBPLATMIG-2780
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP MIS Alerts" to call screen
    Then I see element with label: " Source"
    And I logout from application