@ignore
@REVIEW_ME

@common
@P2
@UserMenuItemAccess
Feature: [BASE][P2] User Access To Menu Items

  Background:
    Given I open environment

  @DNBPLATMIG-1047
  Scenario: User menu access
    Given I log into application by login: "admin" and password: "password"
    Then I check menu items access of logged user based on assigned roles based on file: "menu_item_access.csv"

  @DNBPLATMIG-1047
  Scenario: User menu access
    Given I log into application by login: "at_user_cases_role" and password: "Password1"
    Then I check menu items access of logged user based on assigned roles based on file: "menu_item_access.csv"
#  @DNBPLATMIG-1047
#  Scenario: User menu access
#    Given I log into application by login: "at_wlm_administration" and password: "Password1"
#    # Given I log into application by login: "admin" and password: "password"
#    Then I check menu items access of logged user based on assigned roles based on file: "menu_item_access2.csv"
#
#  @DNBPLATMIG-1047
#  Scenario: User menu access
#    Given I log into application by login: "at_wlm_investigator" and password: "Password1"
#    # Given I log into application by login: "admin" and password: "password"
#    Then I check menu items access of logged user based on assigned roles based on file: "menu_item_access2.csv"
#
#  @DNBPLATMIG-1047
#  Scenario: User menu access
#    Given I log into application by login: "at_wlm_controller" and password: "Password1"
#    # Given I log into application by login: "admin" and password: "password"
#    Then I check menu items access of logged user based on assigned roles based on file: "menu_item_access2.csv"