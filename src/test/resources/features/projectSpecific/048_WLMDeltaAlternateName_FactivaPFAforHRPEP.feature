#mvn clean verify -Dcucumber.filter.tags="@PRO_048_WLMDeltaAlternateName_FactivaPFAforHRPEPS"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_048_WLMDeltaAlternateName_FactivaPFAforHRPEPS
@BHFSGEP-1373
@screenshot

Feature: Project Specific - 048 - QA WLM - WLM_Checks_Config Verification_Delta Alternate Name against Factiva PFA for HR PEPS - Verify Delta Alternate Name against Factiva PFA for HR PEPS

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Alternate Name against Factiva PFA for HR PEPS
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Alternate Name against Factiva PFA for HR PEPS" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Alternate Name against Factiva PFA for HR PEPS"
    Then I see value: "Delta Alternate Name against Factiva PFA for HR PEPS" in field: "sectionDetailRow"
    And I see value: "Delta AlternateName matches against Full on Factiva PFA For High Risk PEP" in field: "sectionDetailRow"
    Then I see value: "EXTENDED_DJ_Name_High_Risk_PEP_Full" in field: "ab-ruleset-content"
    And I see value: "FACTIVA PFA" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |