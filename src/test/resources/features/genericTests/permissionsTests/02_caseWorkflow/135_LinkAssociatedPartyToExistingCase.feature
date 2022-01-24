#mvn clean verify -Dcucumber.filter.tags="@GEN_135_LinkAssociatedPartyToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#Functionality Not working as intednded

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_135_LinkAssociatedPartyToExistingCase
@ignore

Feature: Permissions - 135 - Case - Link Associated Party To Existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party to existing case (from main associated party details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I get Associated Party Name on Associated Party Details Page
    And I link Associated Party to existing Case on Associated Party Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I select first entity checkbox on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I select remembered Associated Party on Case Details Page
    Then I assert that Case is linked to Associated Party in Case tab on Associated Party Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |