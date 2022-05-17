#mvn clean verify -Dcucumber.filter.tags="@PRO_cc" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_018_WLMDataSourceDetails
@screenshot

Feature: Project Specific - 018 - WLM - Verify Detection Manager
  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Labels"
    And I click on link with text: "Subject"
    Then I assert that the title of the page contains: "Detection Manager"

    Examples:
      | user                       |
      | admin                      |