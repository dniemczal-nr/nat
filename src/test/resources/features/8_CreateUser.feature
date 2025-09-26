#mvn clean verify -Dtags="@8" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@8
@NetReveal
@BasePlat
@UserCreation

Feature: 8 Create user

  Background:
    Given I open NetReveal Environment

  @8-1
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
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    Then I assert that created user is present on the Users list
    And I am on Main Menu
    And I log out

    Examples:
      | Login                 | Password  | Confirm Password | First Name | Last Name         | Role                  | Domain | Org_Unit     |
      | wlm_supervisor        | Password1 | Password1        | wlm        | supervisor        | WLM Supervisor        | WLM    | Nordea Group |
      | wlm_investigator      | Password1 | Password1        | wlm        | investigator      | WLM Investigator      | WLM    | Nordea Group |
      | wlm_quality-assurance | Password1 | Password1        | wlm        | quality-assurance | WLM Quality Assurance | WLM    | Nordea Group |

  @8-2
  @ignore
  @NetRevealSanity
  @Authentication
  @CreateUser
  @OpenJDK
  @Administration
  @Users
  @LogIn
  @Functional
  @Sanity
  @Sanity8-2
  @Sanity94
  @Sanity95
  @Sanity95_AML
  @Sanity95_WLM
  Scenario: BasePlatform: create a user and change its password
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And I provide following values using unique login on Create User screen:
      | field            | value         |
      | Login            | test_user_8-2 |
      | Password         | Password123!     |
      | Confirm Password | Password123!     |
      | First Name       | FirstName     |
      | Last Name        | LastName      |
    And I save user details
    Then I assert that I see "CFG-10058 - Action completed successfully." success message
    When I click on link with text: "Groups"
    And I add user to "System Administration Group" group on User Details screen
    And I am on Main Menu
    And I log out
    And I log into application by saved credentials
    And I hover over element by title: "User - ALT+U"
    And I click on link with text: "Change Password"
    And I change password to "Testtest123" and save it
    Then I assert that I see "CBP-11101 - Please login again as you have changed your password." alert message
    When I log into application by saved credentials
    Then I am on Main Menu
    And I log out

  @8-3
  @ignore
  @P2
  @Functional
  @Positive
  @Permissions
  @Administration
  @Authentication
  @Users
  @CreateUser
  Scenario Outline: 8-3 Verify that "<User>" can create a user through the "Create User" menu option
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And I provide following values on Create User screen:
      | field            | value        |
      | Login            | <Login>      |
      | Password         | <Password>   |
      | Confirm Password | <Password>   |
      | First Name       | <First Name> |
      | Last Name        | <Last Name>  |
    And I save user details
    Then I assert that I see "CFG-10058 - Action completed successfully." success message
    And I assert that the title of the page contains: "Edit User"
    And I am on Main Menu
    And I log out

  @EBE000320-3715
    Examples:
      | User                         | Login            | Password   | First Name  | Last Name |
      | WLM User Administrator group | create_user_test | Password1! | create_user | test      |