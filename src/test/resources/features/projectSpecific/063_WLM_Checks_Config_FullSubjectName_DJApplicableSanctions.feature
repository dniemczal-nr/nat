#mvn clean verify -Dcucumber.filter.tags="@PRO_063_WLM_Checks_Config_FullSubjectName_DJApplicableSanctions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_063_WLM_Checks_Config_FullSubjectName_DJApplicableSanctions
@BHFSGEP-1402
@screenshot

Feature: Project Specific - 063 - QA WLM - WLM_Checks_Config Full Subject Name against DJ Applicable Sanctions - Verify Full Subject Name against DJ Applicable Sanctions check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Full Subject Name against DJ Applicable Sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Full Subject Name against DJ Applicable Sanctions" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Full Subject Name against DJ Applicable Sanctions"
    Then I see value: "Full Subject Name against DJ Applicable Sanctions" in field: "sectionDetailRow"
    And I see value: "Full Subject Name matches against Delta DJ Applicable Sanction list group" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_App_Sanct_Name_Delta" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 70%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "DJ Applicable Sanctions Group" in field: "ab-ruleset-content"
    And I see value: "organization" in field: "ab-ruleset-content"
    And I see value: "listentry_sfp_upload_timestamp" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |