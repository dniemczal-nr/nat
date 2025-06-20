#mvn clean verify -Dcucumber.filter.tags="@GEN_143_ChangeRelationshipTypeOfAssociatedPartyToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_143_ChangeRelationshipTypeOfAssociatedPartyToCase
@NetRevealOOTB

Feature: Permissions - 143 - Case - Change relationship type of Associated Party to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of associated party to case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "<type>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I link Associated Party if there is no Associated Party linked on Case Details Page
    And I get first Associated Party Name on Case Details Page
    And I change relationship type on Case Details Page
    Then I assert that remembered relationship type is present on Case Details Page

    Examples:
      | user                 | status              | type                      |
      | admin                | Under Investigation |                           |
      | test-wlminvestigator | Under Investigation |                           |
      | test-wlmsupervisor   | Under Investigation |                           |
      | test-cddinvestigator | Under Investigation |                           |
      | test-cddsupervisor   | Under Investigation |                           |