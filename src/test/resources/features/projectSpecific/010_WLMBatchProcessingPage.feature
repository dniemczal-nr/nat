#mvn clean verify -Dcucumber.filter.tags="@PRO_010_WLMBatchProcessingPage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_010_WLMBatchProcessingPage
@screenshot

Feature: Project Specific - 010 - WLM - Verify Contents On Batch Processing Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And I click element by id: "sectionBatchProcessing_input__TRANSFORMER"
    Then I assert that the title of the page contains: "Batch Processing"

    Examples:
      | user                       |
      | admin                      |