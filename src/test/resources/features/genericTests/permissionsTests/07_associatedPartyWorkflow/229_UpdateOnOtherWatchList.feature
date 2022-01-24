#mvn clean verify -Dcucumber.filter.tags="@GEN_229_UpdateOnOtherWatchList" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_229_UpdateOnOtherWatchList

Feature: Permissions - 229 - Associated Party - Update On Other Watch List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update on other watch list
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I update On Other Watch List factor on Associated Party Details Page
    Then I assert that remembered On Other Watch List factor is present on Associated Party Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |