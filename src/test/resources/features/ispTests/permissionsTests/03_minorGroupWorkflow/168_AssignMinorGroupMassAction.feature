#mvn clean verify -Dtags="@AssignMinorGroupMassAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AssignMinorGroupMassAction

Feature: Permissions - 168 - Minor Groups - Assign Minor Group Mass Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute Assign Mass Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first Minor Group checkbox and choose Assign icon (Mass Action)
    And I select group "ISP AML Analyst" to whom the Minor Group will be assigned
    And I select first available Minor Group
    Then I assert that Minor Group is assigned to "ISP AML Analyst" on Minor Group Details Page

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |