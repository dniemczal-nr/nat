#mvn clean verify -Dtags="@UserCreationOutline" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@P2
@NoWLM
@UserCreationOutline
@UserCreation

Feature: NetReveal user creation

  Background:
    Given I open NetReveal Environment

  @NetReveal
  Scenario Outline: A test for NetReveal User Creation with <Role> Role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I am filling fields with value and random id added to login:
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
      | Login                 | Password  | Confirm Password | First Name | Last Name         | Role                  | Domain | Org_Unit     |
      | wlm_supervisor        | Password1 | Password1        | wlm        | supervisor        | WLM Supervisor        | WLM    | Nordea Group |
      | wlm_investigator      | Password1 | Password1        | wlm        | investigator      | WLM Investigator      | WLM    | Nordea Group |
      | wlm_quality-assurance | Password1 | Password1        | wlm        | quality-assurance | WLM Quality Assurance | WLM    | Nordea Group |

