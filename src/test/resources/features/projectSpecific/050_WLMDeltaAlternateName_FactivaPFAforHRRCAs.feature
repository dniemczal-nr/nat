#mvn clean verify -Dcucumber.filter.tags="@PRO_050_WLMDeltaAlternateName_FactivaPFAforHRRCAs"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_050_WLMDeltaAlternateName_FactivaPFAforHRRCAs
@BHFSGEP-1375
@screenshot

Feature: Project Specific - 050 - QA WLM - WLM_Checks_Config Delta Alternate Name against Factiva PFA for HR RCAs - Verify Delta Alternate Name against Factiva PFA for HR RCAs check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Alternate Name against Factiva PFA for HR RCA
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Alternate Name against Factiva PFA for HR RCAs" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Alternate Name against Factiva PFA for HR RCAs"
    Then I see value: "Delta Alternate Name against Factiva PFA for HR RCAs" in field: "sectionDetailRow"
    And I see value: "Delta Alternate Name matches against Full on Factiva PFA For High Risk Relatives or Close Associates" in field: "sectionDetailRow"
    Then I see value: "EXTENDED_DJ_Name_High_Risk_RCA_Full" in field: "ab-ruleset-content"
    And I see value: "FACTIVA PFA" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |