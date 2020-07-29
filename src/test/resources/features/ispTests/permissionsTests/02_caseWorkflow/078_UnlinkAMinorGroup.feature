#mvn clean verify -Dtags="@UnlinkCaseFromMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UnlinkCaseFromMinorGroup

Feature:  Permissions - 078 - Case - Unlink Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink case from a minor group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I navigate to "Cases" tab on Minor Group Details Page
    And I search Cases assigned to "ISP AML Analyst" on Minor Group Details Page
    And I get first available Case Id on Minor Group Details Page
    And I unlink first available Case from Minor Group on Minor Group Details Page
    Then I assert that Case is unliked from Minor Group in Cases Tab on Minor Group Details Page

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |