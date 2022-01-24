#mvn clean verify -Dcucumber.filter.tags="@GEN_221_LinkAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_221_LinkAssociatedParty

Feature: Permissions - 221 - Associated Party - Link Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Other Associated Parties" tab on Associated Party Details Page
    And I link another Associated Party to Associated Party on Associated Party Details Page
    Then I assert that remembered Associated Party is present on Associated Party Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |