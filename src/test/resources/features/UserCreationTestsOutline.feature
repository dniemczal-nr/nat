#mvn clean verify -Dtags="@UserCreationOutline" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealNonSanity
@UserCreationOutline
@UserCreation
@NetRevealNoWLMRT
@P2
Feature: NetReveal user creation

  Background:
    Given I open NetReveal Environment

  @NetReveal
  Scenario Outline: A test for NetReveal User Creation with <Role> Role
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I filling fields with value and random id added to login:
      | field            | value              |
      | Login            | <Login>            |
      | Password         | <Password>         |
      | Confirm Password | <Confirm Password> |
      | First Name       | <First Name>       |
      | Last Name        | <Last Name>        |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

    Examples:
      | Login                             | Password  | Confirm Password | First Name | Last Name                     | Role                              | Domain | Org_Unit |
      | wlm_read-only                     | Password1 | Password1        | wlm        | read-only                     | WLM Read-Only                     | WLM    | Group    |
      | wlm_real-time-investigator        | Password1 | Password1        | wlm        | real-time-investigator        | WLM Real Time Investigator        | WLM    | Group    |
      | wlm_real-time-senior-investigator | Password1 | Password1        | wlm        | real-time-senior-investigator | WLM Real Time Senior Investigator | WLM    | Group    |

