#mvn clean test -Dtags="@NetReveal_7.6" -Denv="http://iedc1nkmdevv0531:9090/netreveal/login.do" -DNRversion="7.6"

@NetReveal_7.6
Feature: NetReveal sanity tests for version 7.6
    Background:
      Given I open NetReveal Environment

    Scenario: A test for NetReveal Login and Logout
      When I log into NetReveal application by login: "admin" and password: "password"
      And I am on Main Menu
      And I am logging out
      Then I am on the NetReveal LoginPage

Feature: NetReveal User Profiles for version 7.6
  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal User Creation with WLM Read-Only Role
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am choosing Create User
    And on the page Create User I filling fields with value:
      | field            | value         |
      | Login            | wlm_read-only |
      | Password         | Password1     |
      | Confirm Password | Password1     |
      | First Name       | wlm           |
      | Last Name        | read-only     |
    And I am saving Create User
    And I am going to Create User Role Tab
    And I am creating Create User Role with Role: "WLM Read-Only", Domain: "WLM", Organization Unit: "Group"
    Then I am choosing Users
    And I am clicking on "wlm_read-only" User from list

  Scenario: A test for NetReveal User Creation with WLM Real Time investigator
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am choosing Create User
    And on the page Create User I filling fields with value:
      | field            | value                      |
      | Login            | wlm_real-time-investigator |
      | Password         | Password1                  |
      | Confirm Password | Password1                  |
      | First Name       | wlm                        |
      | Last Name        | real-time-investigator     |
    And I am saving Create User
    And I am going to Create User Role Tab
    And I am creating Create User Role with Role: "WLM Real Time investigator", Domain: "WLM", Organization Unit: "Group"
    Then I am choosing Users
    And I am clicking on "wlm_real-time-investigator" User from list

  Scenario: A test for NetReveal User Creation with WLM Real Time Senior investigator
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am choosing Create User
    And on the page Create User I filling fields with value:
      | field            | value                             |
      | Login            | wlm_real-time-senior-investigator |
      | Password         | Password1                         |
      | Confirm Password | Password1                         |
      | First Name       | wlm                               |
      | Last Name        | real-time-senior-investigator     |
    And I am saving Create User
    And I am going to Create User Role Tab
    And I am creating Create User Role with Role: "WLM Real Time Senior investigator", Domain: "WLM", Organization Unit: "Group"
    Then I am choosing Users
    And I am clicking on "wlm_real-time-senior-investigator" User from list
