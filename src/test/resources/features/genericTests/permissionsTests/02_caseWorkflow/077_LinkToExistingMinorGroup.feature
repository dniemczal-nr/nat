#mvn clean verify -Dcucumber.filter.tags="@GEN_077_LinkCaseToExistingMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@Smoke_Tests
@GEN_077_LinkCaseToExistingMinorGroup
@NetRevealOOTB

Feature:  Permissions - 077 - Case - Link to a Existing Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link case to a existing minor group (single action) from minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I navigate to "Cases" tab on Minor Group Details Page
    And I link Case to Existing Minor Group (single action) on Minor Group Details Page
    Then I assert that Existing Minor Group is linked to Case in Cases Tab on Minor Group Details Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |
      | test-cddwlmuser      |