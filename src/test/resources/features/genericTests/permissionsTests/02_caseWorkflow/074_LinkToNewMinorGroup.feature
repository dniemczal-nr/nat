#mvn clean verify -Dcucumber.filter.tags="@GEN_074_LinkCaseToNewMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@Smoke
@GEN_074_LinkCaseToNewMinorGroup
@NetRevealOOTB

Feature:  Permissions - 074 - Case - Link to a New Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link case to a new minor group (single action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Link to a New Minor Group" on Case Details Page
    And I link Case to new Minor Group (single action) on Case Details Page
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