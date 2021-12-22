#mvn clean verify -Dcucumber.filter.tags="@PRO_080_WLM_Detection_Checks-SubjectDataSource"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_080_WLM_Detection_Checks-SubjectDataSource
@BHFSGEP-1444
@screenshot

Feature: Project Specific - 080 - QA WLM - WLM_Detection Checks-Subject Data Source - Verify Subject data source fields for detection checks in system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Detection Checks Subject Data Source
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    Then I see value: "Check Name" in field: "DataTables_sort_wrapper"
    And I see link with text: "Delta Alternate Name against DJ Applicable Sanctions"
    And I see link with text: "Delta Subject Name and DOB and CTRY against Factiva PFA for HR PEPS"

    Examples:
      | user  |
      | admin |