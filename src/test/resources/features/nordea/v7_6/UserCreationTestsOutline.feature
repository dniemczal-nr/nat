#mvn clean verify -Dtags="@UserCreationOutline_7.6" -DNRversion="7.6"

@NetRevealNonSanity_7.6
@UserCreation_7.6
@UserCreationOutline_7.6
Feature: NetReveal user creation for version 7.6

  Background:
    Given I open NetReveal Environment

  @NetReveal_7.6
  Scenario Outline: A test for NetReveal User Creation with <Role> Role
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am choosing User Create Section
    And on the page User Create I filling fields with value and random id added to login:
      | field            | value             |
      | Login            | <Login_Value>     |
      | Password         | <Pass_Value>      |
      | Confirm Password | <Conf_Pass_Value> |
      | First Name       | <F_Name_Value>    |
      | Last Name        | <L_Name_Value>    |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    Then I am on Main Menu
    And I am choosing Users Section
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

    Examples:
      | Login_Value                       | Pass_Value | Conf_Pass_Value | F_Name_Value | L_Name_Value                  | Role                              | Domain | Org_Unit |
      | wlm_read-only                     | Password1  | Password1       | wlm          | read-only                     | WLM Read-Only                     | WLM    | Group    |
      | wlm_real-time-investigator        | Password1  | Password1       | wlm          | real-time-investigator        | WLM Real Time Investigator        | WLM    | Group    |
      | wlm_real-time-senior-investigator | Password1  | Password1       | wlm          | real-time-senior-investigator | WLM Real Time Senior Investigator | WLM    | Group    |

