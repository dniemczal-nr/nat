#mvn clean verify -Dcucumber.filter.tags="@PRO_053_WLMDeltaSubjectName_FactivaPFAforSRRCAs"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_053_WLMDeltaSubjectName_FactivaPFAforSRRCAs
@BHFSGEP-1378
@screenshot

Feature: Project Specific - 053 - QA WLM - WLM_Checks_Config Delta Subject Name against Factiva PFA for SR RCAs - Verify Delta Subject Name against Factiva PFA for SR RCAs check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Subject Name against Factiva PFA for SR RCAs
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Subject Name against Factiva PFA for SR RCAs" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Subject Name against Factiva PFA for SR RCAs"
    Then I see value: "Delta Subject Name against Factiva PFA for SR RCAs" in field: "sectionDetailRow"
    And I see value: "Delta Subject Name matches against Full on Factiva PFA For Standard Risk Relatives or Close Associates" in field: "sectionDetailRow"
    And I see value: "delta_record_flag" in field: "ab-ruleset-content"
    Then I see value: "EXTENDED_DJ_Name_Standard_Risk_RCA_Full" in field: "ab-ruleset-content"
    And I see value: "FACTIVA PFA" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Match >= 85%" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"

    Examples:
      | user                       |
      | admin                      |