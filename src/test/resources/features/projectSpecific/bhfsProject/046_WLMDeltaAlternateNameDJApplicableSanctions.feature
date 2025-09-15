#mvn clean verify -Dcucumber.filter.tags="@PRO_046_WLMDeltaAlternateNameDJApplicableSanctions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_046_WLMDeltaAlternateNameDJApplicableSanctions
@BHFSGEP-1371
@screenshot

Feature: Project Specific - 046 - WLM_Checks_Config Delta Alternate Name against DJ Applicable Sanctions - Verify Delta Alternate Name against DJ Applicable Sanctions check is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Delta Alternate Name against DJ Applicable Sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "Subject"
    And I click element by id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I enter value: "Delta Alternate Name against DJ Applicable Sanctions" to filter field: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    And I click on link with text: "Delta Alternate Name against DJ Applicable Sanctions"
    Then I see value: "Delta Alternate Name against DJ Applicable Sanctions" in field: "sectionDetailRow"
    And I see value: "Delta Alternate Name matches against Full DJ Applicable Sanction list group" in field: "sectionDetailRow"
    Then I see value: "EXTENDED_DJ_App_Sanct_Name_Full" in field: "ab-ruleset-content"
    And I see value: "Fuzzy Abbreviation Match >= 91%" in field: "ab-ruleset-content"
    And I see value: "DJ Applicable Sanctions Group" in field: "ab-ruleset-content"
    And I see value: "Subject Dow Jones PFA Exclusion List" in field: "ab-ruleset-content"

    Examples:
      | user  |
      | admin |