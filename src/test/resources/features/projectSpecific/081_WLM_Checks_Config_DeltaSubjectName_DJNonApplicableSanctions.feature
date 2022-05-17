#mvn clean verify -Dcucumber.filter.tags="@PRO_081_WLM_Checks_Config_DeltaSubjectName_DJNonApplicableSanctions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_081_WLM_Checks_Config_DeltaSubjectName_DJNonApplicableSanctions
@BHFSGEP-1476
@screenshot

Feature: Project Specific - 081 - QA WLM - WLM_Checks_Config Delta Subject Name against DJ Non Applicable Sanctions - Verify Delta Subject Name against DJ Non Applicable Sanctions check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Subject Name against DJ Non Applicable Sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Subject Name against DJ Non Applicable Sanctions" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Subject Name against DJ Non Applicable Sanctions"
    Then I see value: "Delta Subject Name against DJ Non Applicable Sanctions" in field: "sectionDetailRow"
    And I see value: "Delta Subject Name matches against Full DJ Non Applicable Sanction list group" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_Non_App_Sanct_Name_Full" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "fp_wlm_timestamp_str" in field: "ab-ruleset-content"
    And I see value: "organization" in field: "ab-ruleset-content"
    And I see value: "DJ Non Applicable Sanctions Group" in field: "ab-ruleset-content"
    And I see value: "listentry_sfp_upload_timestamp" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |