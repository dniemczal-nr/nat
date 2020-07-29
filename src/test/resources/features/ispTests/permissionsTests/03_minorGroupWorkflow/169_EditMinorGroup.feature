#mvn clean verify -Dtags="@EditMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@EditMinorGroup

Feature: Permissions - 169 - Minor Groups - Edit Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Edit Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I am updating description area with text on Minor Group Details Page
    Then I assert that description area contains text entered during the edition on Minor Group Details Page

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |