#mvn clean verify -Dtags="@AssignCaseSingleAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AssignCaseSingleAction
@Ignore

Feature:  Permissions - 070 - Case - Assign Single Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign Case (single action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"


    Examples:
      | user  |
      | admin |