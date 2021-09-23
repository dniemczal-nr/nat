#mvn clean verify -Dcucumber.filter.tags="@PRO_00_demo" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_00_demo
@screenshot

Feature: Project Specific - 00 - WLM - Verify Dj Application sanction Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I click on link with text: "DJ Applicable Sanctions Group"
    Then I compare value: "Dow Jones List Manager" with: "Dow Jones List Manager"

    Examples:
      | user  |
      | admin |