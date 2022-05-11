#mvn clean verify -Dcucumber.filter.tags="@PRO_007_WLMDowJonesPFA_PEP_RCA" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_007_WLMDowJonesPFA_PEP_RCA
@screenshot

Feature: Project Specific - 007 - WLM - Verify DJ PFA PEP RCA Structure And Fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I click on link with text: "FACTIVA PFA"
    And I scroll to element with id: "sort2204_HeaderRow"
    And I click icon button with hint: "Watch Person Details"
    And I click element by id: "back"
    Then I assert that the title of the page contains: "Dow Jones List Manager"

    Examples:
      | user                       |
      | admin                      |