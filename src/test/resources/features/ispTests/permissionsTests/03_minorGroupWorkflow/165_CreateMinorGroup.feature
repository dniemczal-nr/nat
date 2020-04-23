#mvn clean verify -Dtags="@CreateMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@CreateMinorGroup

Feature: Permissions - 165 - Minor Groups - Create Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create a Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields and save to create a Minor Group
    Then I assert that Minor Group is created successfully and is in status: "New"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |