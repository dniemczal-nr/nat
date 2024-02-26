#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@71
@BasePlat
@MainMenu
@NetReveal
Feature: 71 Help menu item

  Background:
    Given I open NetReveal Environment

  @ignore
  @71-1
  @P2
  @AML
  @Permissions
  @Functional
  @Positive
  Scenario Outline: 71-1 Logged user with <User Role> role can open <Page> item from menu and it is displayed correctly
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that there are "2" browser tabs opened
    And I assert that the URL of opened browser tab contains "<URL>"
    And I switch to the NetReveal browser tab
    And I log out

  @EBE000320-1036
    Examples:
      | User Role                              | Page                                                | URL                                       |
      | Command and Control Administrator Role | Help->Command And Control Report Builder User Guide | /Command%20And%20Control%20UI%20Guide.pdf |
      | Scenario Manager Lists - Denmark Role  | Help->Scenario Manager User Guide                   | /Scenario%20Manager%20UI%20Guide.pdf      |

  @EBE000320-1036
  @EBE000320-1906
    Examples:
      | User Role                 | Page                              | URL                                  |
      | AML Scenario Manager Role | Help->Scenario Manager User Guide | /Scenario%20Manager%20UI%20Guide.pdf |

#  @ignore
#  @71-2
#  @P2
#  @AML
#  @Permissions
#  @Functional
#  @Positive
#  @EBE000320-1036
#  Scenario Outline: 71-1 Logged user with <User Role> role can open <Page> item from menu and it is displayed correctly
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "<Page>"
#    Then I assert that 'About NetReveal' window is displayed and I am able to close it by clicking 'Ok'
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User Role                  | Page        |
#      | System Administration Role | Help->About |