#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_Background
@createTestUsers

Feature: Background - 01 - Users - Create Test User if it does not exist

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Test User "<userToCreate>" if it does not exist
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I find user login "<userToCreate>" on Users Page
    And I take screenshot and save to "Screenshots" local files
    And I check if user login "<userToCreate>" exists on the filtered Users List and save this information on Users Page
    And I take screenshot and save to "Screenshots" local files
    And I click Create User if user login does not exist on Users Page
    And I am providing and submitting created user details if user does not exist on Create User Page:
      | field           | value            |
      | Login           | <userToCreate>   |
      | Password        | Password1!       |
      | First Name      | <firstName>      |
      | Last Name       | <lastName>       |
      | Password Expiry | <passwordExpiry> |
    And I navigate to "Groups" tab if user does not exist on Edit User Page
    And I add following Groups to user in Groups Tab If user did not exist before on Edit User Page:
      | field  | value                          |
      | group1 | WLM Investigator Reports Group |
      | group2 | WLM Investigation Group        |

    Examples:
      | user  | userToCreate              | firstName | lastName         | passwordExpiry |
      | admin | autotests_wlminvestigator | autotest  | wlm investigator | 300            |

  Scenario Outline: Create Test User "<userToCreate>" if it does not exist
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I find user login "<userToCreate>" on Users Page
    And I take screenshot and save to "Screenshots" local files
    And I check if user login "<userToCreate>" exists on the filtered Users List and save this information on Users Page
    And I take screenshot and save to "Screenshots" local files
    And I click Create User if user login does not exist on Users Page
    And I am providing and submitting created user details if user does not exist on Create User Page:
      | field           | value            |
      | Login           | <userToCreate>   |
      | Password        | Password1!       |
      | First Name      | <firstName>      |
      | Last Name       | <lastName>       |
      | Password Expiry | <passwordExpiry> |
    And I navigate to "Groups" tab if user does not exist on Edit User Page
    And I add following Groups to user in Groups Tab If user did not exist before on Edit User Page:
      | field  | value                          |
      | group2 | WLM Investigation Group        |
      | group1 | WLM Investigator Reports Group |
      | group1 | WLM Supervisor Reports Group   |
      | group2 | WLM Supervisor Group           |
      | group2 | WLM Report Administrator       |

    Examples:
      | user  | userToCreate            | firstName | lastName       | passwordExpiry |
      | admin | autotests_wlmsupervisor | autotest  | wlm supervisor | 300            |