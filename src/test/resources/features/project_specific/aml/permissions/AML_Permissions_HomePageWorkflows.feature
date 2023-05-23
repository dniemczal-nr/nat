@all
@common
@aml
@P2
@AMLPermisions
Feature: [AML][P2][DNBPLATMIG-2468] Permission - AML Permission for workflows in Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-2468
  Scenario:  [AC S1] From AML analyst login, Application should through proper understandable warning for Assign
  international unit alert to investigator user.
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "AML Alerts"
    And I logout from application