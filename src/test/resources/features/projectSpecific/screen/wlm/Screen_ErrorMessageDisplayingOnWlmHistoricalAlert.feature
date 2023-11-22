@all
@screen
@P2
@WLM_ErrorMessageOnWlmHistoricalAlertScreen

Feature: [WLM][P2][DNBPLATMIG-5060] Screen WLM - Error message is displaying on 'WLM Historical Alert' screen

  Background:
    Given I open environment 

  @DNBPLATMIG-5060
  Scenario: Error message is displaying on 'WLM Historical Alert' screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->WLM Historical Alerts" to call screen
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I do not see warning containing message: "ORA-00918: kolonnen er ikke unikt definert"