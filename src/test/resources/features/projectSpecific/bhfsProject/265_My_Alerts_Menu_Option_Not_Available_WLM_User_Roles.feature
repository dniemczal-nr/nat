#mvn clean verify -Dcucumber.filter.tags="@PRO_265_My_Alerts_Menu_Option_Not_Available_WLM_User_Roles"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_265_My_Alerts_Menu_Option_Not_Available_WLM_User_Roles
@BHFSGEP-6875
@screenshot

Feature: Project Specific - 265 - "My Alerts" menu option not available for WLM L3/L4/L5 user roles.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "My Alerts" menu option not available for WLM L3/L4/L5 user roles.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"

    Examples:
      | user                 |
#      | test-wlml3           |
#      | test-wlml4           |
#      | test-wlml5           |
      | test-wlminvestigator |
      | test-wlmsupervisor   |