#mvn clean verify -Dcucumber.filter.tags="@PRO_008_WLMDJSubjectDataSources" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_008_WLMDJSubjectDataSources
@screenshot

Feature: Project Specific - 008 - WLM - Verify Subject Data Sources

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    And I click on link with text: "Subject"
    Then I assert that the title of the page contains: "DataSource Manager"

    Examples:
      | user                       |
      | admin                      |