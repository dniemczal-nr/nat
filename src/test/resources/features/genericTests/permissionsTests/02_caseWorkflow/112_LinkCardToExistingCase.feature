#mvn clean verify -Dcucumber.filter.tags="@GEN_112_LinkCardToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

        #Functionality Not working as intednded


@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_112_LinkCardToExistingCase
@ignore

Feature: Permissions - 112 - Case - Link Card To Existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a card to existing case (from main transaction details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I access first available Card on Cards Page
    And I link Card to existing Case on Card Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page
    When I select remembered Card on Case Details Page
    And I navigate to "Summary" tab on Card Details Page
    Then I assert that Case with remembered Name is present on Card Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |