#mvn clean verify -Dcucumber.filter.tags="@PRO_009_WLMBusinessAreasSubjectDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_009_WLMBusinessAreasSubjectDS
@screenshot

Feature: Project Specific - 009 - WLM - Verify Business Area Procesing Data

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Business Area processing"
    And I click element by id: "sectionBusinessAreaProcessing_input__BUSINESS_AREA_ID"
    Then I assert that the title of the page contains: "Business Area Processing"

    Examples:
      | user                       |
      | admin                      |