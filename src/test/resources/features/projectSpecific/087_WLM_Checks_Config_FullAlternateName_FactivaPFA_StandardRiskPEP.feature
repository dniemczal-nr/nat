#mvn clean verify -Dcucumber.filter.tags="@PRO_087_WLM_Checks_Config_FullAlternateName_FactivaPFA_StandardRiskPEP"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_087_WLM_Checks_Config_FullAlternateName_FactivaPFA_StandardRiskPEP
@BHFSGEP-1426
@screenshot

Feature: Project Specific - 087 - QA WLM - WLM_Checks_Config Full Alternate Name matches against Delta on Factiva PFA For Standard Risk PEP - VerifyFull Alternate Name matches against Delta on Factiva PFA For Standard Risk PEP check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Full Alternate Name matches against Delta on Factiva PFA For Standard Risk PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Full Alternate Name against Factiva PFA for SR PEPS" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Full Alternate Name against Factiva PFA for SR PEPS"
    Then I see value: "Full Alternate Name against Factiva PFA for SR PEPS" in field: "sectionDetailRow"
    And I see value: "Full Alternate Name matches against Delta on Factiva PFA For Standard Risk PEP" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_Name_Standard_Risk_PEP_Delta" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"
    And I see value: "fp_wlm_timestamp_str" in field: "ab-ruleset-content"
    And I see value: "organization" in field: "ab-ruleset-content"
    And I see value: "FACTIVA PFA" in field: "ab-ruleset-content"
    And I see value: "listentry_sfp_upload_timestamp" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |