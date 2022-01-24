#mvn clean verify -Dcucumber.filter.tags="@GEN_223_ChangeRelationshipBetweenAssociatedPartyAndAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_223_ChangeRelationshipBetweenAssociatedPartyAndAssociatedParty

Feature: Permissions - 223 - Associated Party - Change Relationship between Associated Party and Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship between associated party and associated party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Other Associated Parties" tab on Associated Party Details Page
    And I link Associated Party if there is no Associated Party linked on Associated Party Details Page
    And I change first relationship type in Subject "Other Associated Parties" tab on Associated Party Details Page
    Then I assert that first relationship type in Subjects tab is changed on Associated Party Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |