#mvn clean verify -Dtags="@34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@34
@Roles
@BasePlat
@NetReveal

Feature: 34 Users Roles

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @34-1
  @ignore
  @OpenJDK
  @NetRevealSanity
  @Authorisation
  @Roles
  @Administration
  @Functional
  @P2
  Scenario: Create a group and add members to it
    When I open menu item: "Administration->Authorisation->Roles"
    And I click Create Role icon on Roles screen
    And I create a new user role with following data:
      | field       | value               |
      | Name        | Test User Role 34-1 |
      | Description | test                |
    When I open role with name "Test User Role 34-1"
    And I click on link with text: "Disable"
    When I click Roles icon on Roles Details screen
    Then I assert that I see that role with name "Test User Role 34-1" is disabled
    And I am on Main Menu
    And I log out

  @ignore
  @34-2
  @BasePlat
  @Roles
  @Negative
  @Functional
  @NetReveal
  @Sepa
  @P2
  @EBE000320-2387
  Scenario: 34-2 Verify that roles is no longer available
    When I open menu item: "Administration->Authorisation->Roles"
    Then I assert that the following roles are not present in the Roles table on Roles screen:
      | L3 Trainee                                    |
      | L3 Investigator                               |
      | L3 International Units Investigator           |
      | L3 Sanctions Response Unit Investigator       |
      | L3 Fraud Investigations Investigator          |
      | WLM Real Time Investigator                    |
      | WLM Real Time Senior Investigator             |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Supervisor                   |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator 4-eyes Required |
      | WLM Read Only                                 |
    And I am on Main Menu
    And I log out

  @ignore
  @34-3
  @BasePlat
  @Roles
  @Positive
  @Functional
  @NetReveal
  @Sepa
  @P2
  @EBE000320-2387
  Scenario: 34-3 Verify that roles are available
    When I open menu item: "Administration->Authorisation->Roles"
    Then I assert that the following roles are present in the Roles table on Roles screen:
      | WLM Administration Role |
      | WLM Investigator        |
      | WLM Quality Assurance   |
      | WLMDummy                |
      | WLM_temp                |
    And I am on Main Menu
    And I log out

  @34-4
  @ignore
  @Functional
  @Positive
  @Administration
  @Authorisation
  @RoleAvailableAndEnabled
  Scenario Outline: 34-4 Verify that the "<Role>" role is present and is enabled in the Roles table on the Roles screen
    When I open menu item: "Administration->Authorisation->Roles"
    Then I assert that the following roles are present and enabled in the Roles table on Roles screen:
      | <Role> |
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3899
    Examples:
      | Role                           |
      | Scenario Manager Lists - FCIIA |

  @34-5
  @ignore
  @Functional
  @Negative
  @Administration
  @Authorisation
  @RoleAvailableButDisabled
  Scenario Outline: 34-5 Verify that the "<Role>" role is present but is disabled in the Roles table on the Roles screen
    When I open menu item: "Administration->Authorisation->Roles"
    Then I assert that the following roles are present and disabled in the Roles table on Roles screen:
      | <Role> |
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3899
    Examples:
      | Role                             |
      | Scenario Manager Lists - Estonia |