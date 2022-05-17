#mvn clean verify -Dcucumber.filter.tags="@PRO_055_WLMDeltaSubjectName_DOB_CTRY_DJAppSanct"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_055_WLMDeltaSubjectName_DOB_CTRY_DJAppSanct
@BHFSGEP-1380
@screenshot

Feature: Project Specific - 055 - QA WLM - WLM_Checks_Config Delta Subject Name and DOB and CTRY against DJ App Sanct - Verify Delta Subject Name and DOB and CTRY against DJ App Sanct check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Subject Name and DOB and CTRY against DJ App Sanct
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Subject Name and DOB and CTRY against DJ App Sanct" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Subject Name and DOB and CTRY against DJ App Sanct"
    Then I see value: "Delta Subject Name and DOB and CTRY against DJ App Sanct" in field: "sectionDetailRow"
    And I see value: "Delta Subject Name AND Date of Birth AND Country matches against Full DJ Applicable Sanction list Group" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_App_Sanct_Name_Full" in field: "ab-ruleset-content"
    And I see value: "DJ_App_Sanct_Country_Full" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 70%" in field: "ab-ruleset-content"
    And I see value: "DJ_App_Sanct_DOB_Full" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "DJ Applicable Sanctions Group" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |