#mvn clean verify -Dtags="@8" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@8
@BasePlat
@UserCreation

Feature: 8 Create user

  Background:
    Given I open NetReveal Environment

  @8-1
  @NetReveal
  @P2
  Scenario Outline: 8-1 Create User with <Role> role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And I provide following values on Create User screen:
      | field            | value              |
      | Login            | <Login>            |
      | Password         | <Password>         |
      | Confirm Password | <Confirm Password> |
      | First Name       | <First Name>       |
      | Last Name        | <Last Name>        |
    And I save user details
    And I open the Roles tab
    And I add user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search for the created user on the Users list
    And I am on Main Menu
    And I log out

    Examples:
      | Login                 | Password  | Confirm Password | First Name | Last Name         | Role                  | Domain | Org_Unit     |
      | wlm_supervisor        | Password1 | Password1        | wlm        | supervisor        | WLM Supervisor        | WLM    | Nordea Group |
#      | wlm_investigator      | Password1 | Password1        | wlm        | investigator      | WLM Investigator      | WLM    | Nordea Group |
#      | wlm_quality-assurance | Password1 | Password1        | wlm        | quality-assurance | WLM Quality Assurance | WLM    | Nordea Group |

