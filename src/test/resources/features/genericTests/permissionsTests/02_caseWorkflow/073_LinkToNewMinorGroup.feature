#mvn clean verify -Dcucumber.filter.tags="@GEN_073_LinkCaseToNewMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_073_LinkCaseToNewMinorGroup
@NetRevealOOTB

Feature:  Permissions - 073 - Case - Link to a New Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link case to a new minor group (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select first available Case checkbox on all Cases Page
    And I link Case to new Minor Group (mass action) on all Cases Page
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    And I click on link with text: "Name"
    And I make sure that value is set to descending
    Then I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user                 | status              | type                      |
      | admin                | Under Investigation |                           |
      | test-wlminvestigator | Under Investigation |                           |
      | test-wlmsupervisor   | Under Investigation |                           |
      | test-cddinvestigator | Under Investigation |                           |
      | test-cddsupervisor   | Under Investigation |                           |
      | test-cddwlmuser      | Under Investigation | CDD - Customer Acceptance |