#mvn clean verify -Dcucumber.filter.tags="@GEN_082_AddAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@GEN_082_AddAssociatedParty

Feature: Permissions - 082 - Case - Add Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add associated party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I add personal Associated Party by clicking plus icon on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I add personal Associated Party by clicking person icon in Subjects tab on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I navigate to "Case Details" tab on Case Details Page
    And I navigate to "Subjects" Tab in Case Details Tab on Case Details Page
    And I add personal Associated Party by clicking person icon in Subjects tab on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page

    Examples:
      | user                 | status              | type                      |
      | admin                |                     |                           |
      | test-wlminvestigator | Under Investigation |                           |
      | test-wlmsupervisor   |                     |                           |
      | test-cddinvestigator |                     |                           |
      | test-cddsupervisor   |                     |                           |
