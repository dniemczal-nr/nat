#mvn clean verify -Dcucumber.filter.tags="@GEN_110_LinkCardToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

##@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@GEN_110_LinkCardToCurrentCase

Feature:  Permissions - 110 - Case - Link Card to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link cards to current case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I access first available Card on Cards Page
    And I link Card to current Case (single action) on Cards Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |
