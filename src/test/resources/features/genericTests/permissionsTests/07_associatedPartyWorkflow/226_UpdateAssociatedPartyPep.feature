#mvn clean verify -Dcucumber.filter.tags="@GEN_226_UpdateAssociatedPartyPep" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_226_UpdateAssociatedPartyPep

Feature: Permissions - 226 - Associated Party - Update Associated Party PEP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I update PEP factor on Associated Party Details Page
    Then I assert that remembered PEP factor is present on Associated Party Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |