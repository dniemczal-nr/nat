#mvn clean verify -Dcucumber.filter.tags="@GEN_142_UnlinkAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_142_UnlinkAssociatedParty
@NetRevealOOTB

Feature: Permissions - 142 - Case - Unlink an Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink an associated party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I link Associated Party if there is no Associated Party linked on Case Details Page
    And I get first Associated Party Name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Associated Party is not present on Case Details Page

    Examples:
      | user                 | status              | type |
      | admin                | Under Investigation |      |
      | test-cddinvestigator | Under Investigation |      |
      | test-cddsupervisor   | Under Investigation |      |
