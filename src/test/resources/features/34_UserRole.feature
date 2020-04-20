#mvn clean verify -Dtags="@34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@34
@Roles
@BasePlat
Feature: Users Roles

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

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
    Then I see success message "CFG-10058 - Action completed successfully."
    When I open role with name "Test User Role 34-1"
    And I click Disable button on Role Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I see success message "CFG-10058 - Action completed successfully"
    When I click on Roles icon on Roles Details screen
    Then I see that role with name "Test User Role 34-1" is diabled
