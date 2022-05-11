#mvn clean verify -Dcucumber.filter.tags="@PRO_011_WLMDataSourceChecks" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_011_WLMDataSourceChecks
@screenshot

Feature: Project Specific - 011 - WLM - Verify Contents On WLM Data Source Checks

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    Then I assert that the title of the page contains: "Detection Check Manager"

    Examples:
      | user                       |
      | admin                      |