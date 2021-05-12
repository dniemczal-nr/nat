@ignore
@REVIEW_ME
@wlm
@P3
@NormalizationRuleSets
Feature: [WLM][P3] Normalization Rule Sets

  Background:
    Given I open environment

  @DNBPLATMIG-607
  Scenario:  Normalization Rule Sets
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Administration->Text Normalization Rule Sets" to call screen
    And I select value: "INSAE-WC:key=1247908:ALIASES" from dropdown list with name: "nrs.ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_sys_norm_field_RuleSetNameNE" in section name: "Normalization Rule Sets"
    And I see value: "Sberbank->" in field: "cell_sys_norm_field_RuleName"
    And I see value: "Sberbank Migrated from 6.5" in field: "cell_sys_norm_field_RuleDescription2"
    And I select menu option: "Logout" to call screen
    And I am on login page
