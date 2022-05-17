#mvn clean verify -Dcucumber.filter.tags="@PRO_083_WLM_Checks_Config_FullSubjectName_DOB_CTRY_DJNonAppSanct"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_083_WLM_Checks_Config_FullSubjectName_DOB_CTRY_DJNonAppSanct
@BHFSGEP-1478
@screenshot

Feature: Project Specific - 083 - QA WLM - WLM_Checks_Config Full Subject Name and DOB and CTRY against DJ Non App Sanct - Verify Full Subject Name and DOB and CTRY against DJ Non App Sanct check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Full Subject Name and DOB and CTRY against DJ Non App Sanct
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Full Subject Name and DOB and CTRY against DJ Non App Sanct" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Full Subject Name and DOB and CTRY against DJ Non App Sanct"
    Then I see value: "Full Subject Name and DOB and CTRY against DJ Non App Sanct" in field: "sectionDetailRow"
    And I see value: "Full Subject Name AND Date of Birth AND Country matches against Delta DJ Non Applicable Sanction list Group" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_Non_App_Sanct_Name_Delta" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "DJ_Non_App_Sanct_Country_Delta" in field: "ab-ruleset-content"
    And I see value: "DJ_Non_App_Sanct_DOB_Delta" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "fp_wlm_timestamp_str" in field: "ab-ruleset-content"
    And I see value: "organization" in field: "ab-ruleset-content"
    And I see value: "DJ Non Applicable Sanctions Group" in field: "ab-ruleset-content"
    And I see value: "listentry_sfp_upload_timestamp" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |