#mvn clean verify -Dtags="@AssignCaseMassAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AssignCaseMassAction
@Ignore

Feature:  Permissions - 069 - Case - Assign Mass Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign Case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"


    Examples:
      | user  |
      | admin |