#mvn clean verify -Dcucumber.filter.tags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
@MainMenu
@NetReveal
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess
@NetRevealMenuItems

Feature: NetReveal User Roles Access test - AML-ADM_850

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - AML-ADM_850
    When I log into NetReveal as "amladm850"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                              | status  |
      | Administration->Maintenance->Lookup List              | visible |
      | Administration->Authentication->Users                 | visible |
      | Command And Control->Report Builder                   | visible |