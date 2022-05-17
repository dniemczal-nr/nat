#mvn clean verify -Dcucumber.filter.tags="@PRO_058_WLMDeltaAlternateName_DOB_CTRY_FactivaPFA_HRRCAs"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_058_WLMDeltaAlternateName_DOB_CTRY_FactivaPFA_HRRCAs
@BHFSGEP-1383
@screenshot

Feature: Project Specific - 058 - QA WLM - WLM_Checks_Config Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs - Verify Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs"
    Then I see value: "Delta Alternate Name and DOB and CTRY against Factiva PFA for HR RCAs" in field: "sectionDetailRow"
    And I see value: "Delta Alternate Name AND Date of Birth AND Country matches against Full on Factiva PFA For High Risk Relatives or Close Associates" in field: "sectionDetailRow"
    And I see value: "subject_alternate_name" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_Name_High_Risk_RCA_Full" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "DJ_Country_High_Risk_RCA_Full" in field: "ab-ruleset-content"
    And I see value: "DJ_DOB_High_Risk_RCA_Full" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "FACTIVA PFA" in field: "ab-ruleset-content"
    And I see value: "organization" in field: "ab-ruleset-content"
    And I see value: "listentry_sfp_upload_timestamp" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |