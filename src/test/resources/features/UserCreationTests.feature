#mvn clean verify -Dtags="@UserCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ignore
@NetRevealNonSanity
@UserCreation
@NetRevealNoWLMRT
@P2
Feature: NetReveal user creation

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal User Creation with WLM Read-Only Role
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I filling fields with value and random id added to login:
      | field            | value         |
      | Login            | wlm_read-only |
      | Password         | Password1     |
      | Confirm Password | Password1     |
      | First Name       | wlm           |
      | Last Name        | read-only     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Read-Only", Domain: "WLM", Organization Unit: "Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

  Scenario: A test for NetReveal User Creation with WLM Real Time investigator
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I filling fields with value and random id added to login:
      | field            | value                      |
      | Login            | wlm_real-time-investigator |
      | Password         | Password1                  |
      | Confirm Password | Password1                  |
      | First Name       | wlm                        |
      | Last Name        | real-time-investigator     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Real Time Investigator", Domain: "WLM", Organization Unit: "Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

  Scenario: A test for NetReveal User Creation with WLM Real Time Senior investigator
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I filling fields with value and random id added to login:
      | field            | value                             |
      | Login            | wlm_real-time-senior-investigator |
      | Password         | Password1                         |
      | Confirm Password | Password1                         |
      | First Name       | wlm                               |
      | Last Name        | real-time-senior-investigator     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Real Time Senior Investigator", Domain: "WLM", Organization Unit: "Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out