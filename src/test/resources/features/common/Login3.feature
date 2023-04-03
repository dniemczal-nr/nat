#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@common
@P3
#@Login
Feature: [BASE][P3][DNBPLATMIG-34] Login verification

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: A test for NetReveal Login
    When I am on login page
    When I log into application by login: "admin" and password: "password"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-34
#  Scenario: A test for NetReveal Login failed
#    When I am on login page
#    When I log into application by login: "admin" and password: "test"
#    And I logout from application
#    Then I am on login page