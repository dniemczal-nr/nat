#mvn clean verify -Dtags="@LinkCardsToCurrentCaseMassAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@LinkCardsToCurrentCaseMassAction

Feature:  Permissions - 109 - Case - Link Cards to Current Case Mass Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link cards to current case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Assigned to   | ISP AML Analyst |
    And I click on first Case Name to see Case Details on all Cases Page
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I select first available Card checkbox on Cards Page
    And I get first available Card Number on Cards Page
    And I link Card to current Case (mass action) on Cards Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |