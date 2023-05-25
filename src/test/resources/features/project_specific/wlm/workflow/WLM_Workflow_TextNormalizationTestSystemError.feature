@all
@common
@wlm
@P2
@WLM_TextNormalizationTestLinkSystemError

Feature: [WLM][P2][DNBPLATMIG-4652] Workflow - System Error while clicking on Text Normalization Test link

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4652
  Scenario: [AC S13] System Error while clicking on Text Normalization Test link
    When I select menu option: "Watchlist Manager->Administration->Text Normalization Rule Sets" to call screen
    And I select value: "Global Rule Set" from dropdown list: "RULE_SET_TYPE"
    And I click button with label: "Search"
    And I click first link in field id: "Test"
    Then I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    And I logout from application

