#mvn clean verify -Dtags="@GEN_107_LinkCardToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_107_LinkCardToNewCase
@ignore

Feature:  Permissions - 107 - Case - Link Card(s) to New Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link card(s) to new case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I select first available Card checkbox on Cards Page
    And I link Card to new Case on Cards Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    And I link Card To Case in Cards tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page
    When I select remembered Card on Case Details Page
    And I navigate to "Summary" tab on Card Details Page
    Then I assert that Case with remembered Name is present on Card Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |