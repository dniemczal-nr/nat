#mvn clean verify -Dcucumber.filter.tags="@GEN_142_UnlinkAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_142_UnlinkAssociatedParty

Feature: Permissions - 142 - Case - Unlink an Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink an associated party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I link Associated Party if there is no Associated Party linked on Case Details Page
    And I get first Associated Party Name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Associated Party is not present on Case Details Page

    Examples:
      | user  |
      | admin |