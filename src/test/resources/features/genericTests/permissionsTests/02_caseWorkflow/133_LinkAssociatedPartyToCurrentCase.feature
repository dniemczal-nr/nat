#mvn clean verify -Dcucumber.filter.tags="@GEN_133_LinkAssociatedPartyToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_133_LinkAssociatedPartyToCurrentCase
@NetRevealOOTB

Feature: Permissions - 133 - Case - Link Associated Party To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party to current case (from main transaction details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I get Associated Party Name on Associated Party Details Page
    And I link Associated Party to current Case on Associated Party Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I select first entity checkbox on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I select remembered Associated Party on Case Details Page
    Then I assert that Case is linked to Associated Party in Case tab on Associated Party Details Page

    Examples:
      | user                 |
#      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |
