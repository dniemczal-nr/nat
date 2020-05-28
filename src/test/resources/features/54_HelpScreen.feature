#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@54
@BasePlat
@MainMenu

Feature: 54 Help menu item

  Background:
    Given I open NetReveal Environment

  @54-1
  @OpenJDK
  @NetReveal
  @P1
  @1520-MenuItemHelp
  Scenario Outline: 54-1 Logged user with <User Role> role can open <Page> item from menu and it is displayed correctly
    When I log into NetReveal as "<User Role>"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that there are "2" browser tabs opened
    And I assert that the URL of opened browser tab contains "<URL>"
    And I switch to the NetReveal browser tab
    And I log out

    Examples:
      | User Role                         | Page                                                | URL                                       |
      | AML Scenario Manager              | Help->Scenario Manager User Guide                   | /Scenario%20Manager%20UI%20Guide.pdf      |
      | Command and Control Administrator | Help->Command And Control Report Builder User Guide | /Command%20And%20Control%20UI%20Guide.pdf |
      | Scenario Manager Lists - Denmark  | Help->Scenario Manager User Guide                   | /Scenario%20Manager%20UI%20Guide.pdf      |