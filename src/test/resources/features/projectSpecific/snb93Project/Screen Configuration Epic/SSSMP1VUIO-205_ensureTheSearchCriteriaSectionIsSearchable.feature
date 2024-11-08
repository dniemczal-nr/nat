#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-667 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-205
@snb_apps_93_1.1.0
@screenshot

Feature: SSSMP1VUIO-205-Ensure that the 'Search Alert' screen is proper

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB Attributes test
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    #CORE ATTRIBUTES CHECK
    And I assert that I can see any element with text "Core Attributes"
    And I assert that I can see any element with the following texts
      | Alert ID             |
      | Created Between      |
      | Last Updated Between |
      | Assigned To          |
      | Assigned By          |
    And I assert that I can see any element with the following ids
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_AlertID|
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_LastUpdatedBetween__FROM|
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM    |
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_LastUpdatedBetween__TO  |
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__TO      |
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedTo              |
    |SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedBy              |

    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field       | value      |
      | Date From   | 01/05/2009 |
      | Alert ID    | %W%        |
      | Assigned By | %t%        |
      | Assigned To | %t%        |
    And I wait for end of the processing
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME            |
      | Yes   | SNB_INFORMATION_REQUESTED_FLAG |
      | No    | SNB_INFORMATION_REQUESTED_FLAG |
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__WLM_AlertShortDescription__WLM_Description_PopupInfo"
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__EIM_AlertRelatedCase__EIM_AlertListAlertMayRelatedCases"
    And I wait here for: "2" seconds
    And I click CLOSE button
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__EIM_AlertMoreDetails__EIM_AlertListOtherDetails"
    And I wait here for: "2" seconds
    And I click CLOSE button
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__WLM_Check_Name__WLM_DetectionCheck_PopUp"
    And I wait here for: "2" seconds
    And I click CLOSE button
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__WLM_CheckReasonSearch__WLM_Reason_Check_PopUp"
    And I wait here for: "2" seconds
    And I click CLOSE button
    And I click popup field by id: "popup_SNB_WLM_AlertsSearchResultsrow0__WLM_InputDataSearch__WLM_CompleteSWIFTMessageSearch_46"


    Examples:
      | users |
      | admin |