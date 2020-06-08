#mvn clean verify -Dtags="@34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@34
@Roles
@BasePlat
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