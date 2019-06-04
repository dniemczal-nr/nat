#mvn clean verify -Dtags="@UserCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#ignored because is only existing as POC for scenario where scenario outline should have been used (compare with UserCreationTestOutline.feature)

@ignore
@NetReveal
@NetRevealNonSanity
@P2
@NoWLM
@UserCreation

Feature: NetReveal user creation

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal User Creation with WLM Supervisor role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I am filling fields with value and random id added to login:
      | field            | value         |
      | Login            | wlm_supervisor |
      | Password         | Password1     |
      | Confirm Password | Password1     |
      | First Name       | wlm           |
      | Last Name        | supervisor     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Supervisor", Domain: "WLM", Organization Unit: "Nordea Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

  Scenario: A test for NetReveal User Creation with WLM Investigator role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I am filling fields with value and random id added to login:
      | field            | value                      |
      | Login            | wlm_investigator |
      | Password         | Password1                  |
      | Confirm Password | Password1                  |
      | First Name       | wlm                        |
      | Last Name        | investigator     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Investigator", Domain: "WLM", Organization Unit: "Nordea Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out

  Scenario: A test for NetReveal User Creation with WLM Quality Assurance role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And On the page User Create I am filling fields with value and random id added to login:
      | field            | value                             |
      | Login            | wlm_quality-assurance |
      | Password         | Password1                         |
      | Confirm Password | Password1                         |
      | First Name       | wlm                               |
      | Last Name        | quality-assurance     |
    And I am saving User Create
    And I am going to User Create Role Tab
    And I am creating user role with values - Role: "WLM Quality Assurance", Domain: "WLM", Organization Unit: "Nordea Group"
    Then I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I am searching created User Login from list
    And I am on Main Menu
    And I am logging out