#mvn clean verify -Dtags="@CloseMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@CloseMinorGroup

Feature: Permissions - 166 - Minor Groups - Close Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute Close Key Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Close" on Minor Groups Details Page
    Then I assert that Minor Group status is "Closed"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |