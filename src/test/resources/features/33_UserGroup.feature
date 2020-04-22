ńcan#mvn clean verify -Dtags="@33" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@33
@Groups
@BasePlat
Feature: Users Groups

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @NetRevealSanity
  @Authentication
  @CreateGroup
  @Administration
  @Groups
  @Functional
  @P2
  Scenario: Create a group and add members to it
    When I open menu item: "Administration->Authentication->Create Group"
    And I create a new user group with following data:
      | field       | value                |
      | Name        | Test User Group 33-1 |
      | Description | test                 |
    Then I see success message "CFG-10058 - Action completed successfully."
    When I am on Main Menu
    And I open menu item: "Menu->Administration->Authentication->Groups"
    And I open group with name "" on Groups screen
    And I open "" tab on Groups screen
    And I add user "" to group
    Then I see user "" in Member Of list

