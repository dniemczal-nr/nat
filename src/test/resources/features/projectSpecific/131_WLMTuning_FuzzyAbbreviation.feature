#mvn clean verify -Dcucumber.filter.tags="@PRO_131_WLMTuning_FuzzyAbbreviation"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_131_WLMTuning_FuzzyAbbreviation
@BHFSGEP-4009
@screenshot

Feature: Project Specific - 131 - WLM Tuning – 90% Fuzzy Abbreviation

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Tuning – 90% Fuzzy Abbreviation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    Then I see page with title: "Detection Check Manager"

    Examples:
      | user  |
      | admin |