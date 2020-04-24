#mvn clean verify -Dtags="@LinkCaseToExistingMinorGroupMassAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@LinkCaseToExistingMinorGroupMassAction

Feature:  Permissions - 075 - Case - Link to a Existing Minor Group Mass Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link case to a existing minor group (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Assigned to   | ISP AML Analyst |
    And I select first available Case checkbox on all Cases Page
    And I link Case to existing Minor Group (mass action) on all Cases Page
    And I click on first Case Name to see Case Details on all Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    Then I assert that Existing Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user        |
      | admin       |
#      | aml_analyst |
#      | aml_officer |