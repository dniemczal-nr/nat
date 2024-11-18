#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-205 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-205
@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-205-Ensure that the 'Search Alert' screen is proper

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB Attributes test
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field       | value      |
      | Date From   | 01/05/2009 |
      | Alert ID    | %W%        |
      | Assigned By | %t%        |
      | Assigned To | %t%        |
    #CORE ATTRIBUTES CHECK
    And I assert that I can see any element with text "Core Attributes"
    And I assert that I can see any element with the following texts
      | Alert ID             |
      | Created Between      |
      | Last Updated Between |
      | Assigned To          |
      | Assigned By          |
    And I assert that I can see any element with the following ids
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AlertID                  |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_LastUpdatedBetween__FROM |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM     |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_LastUpdatedBetween__TO   |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__TO       |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedTo               |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedBy               |
    #ASSIGNMENT ATTRIBUTES CHECK
    And I assert that I can see any element with text "Assignment Attributes"
    And I assert that I can see any element with the following texts
      | Assigned   |
      | Unassigned |
      | All        |
    And I assert that I can see any element with the following ids
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__0 |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__1 |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignmentStatus__2 |
    #LINKED TO CHECK
    And I assert that I can see any element with text "Linked To"
    And I click element by id: "SNB_WLM_AlertsSearch__WLM_AlertsSearch_LinkedTo_Static"
    And I assert that I can see any element with the following texts
      | Message ID         |
      | Case Name          |
      | Main Customer Name |
      | Case Identifier    |
      | Main Customer ID   |
    And I assert that I can see any element with the following ids
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID   |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_CaseName    |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_SubjectName |
      | SNB_WLM_AlertsSearch__WLM_AlertsSearch_CaseID      |
    #SUPPLEMENTARY ATTRIBUTES CHECK
    And I assert that I can see any element with text "Supplementary Attributes"
    And I assert that I can see any element with the following texts
      | Data Source          |
      | Alerted Watch List   |
      | Batch Name           |
      | Organization Unit    |
      | Type/Sub Type        |
      | Customer Segment     |
      | Detection Check      |
      | Check Reason         |
      | Active/Inactive      |
      | Status               |
      | Alert Closed Between |
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | GenericTransaction | AT_DATASOURCE_ID    |
      | SWIFT              | AT_DATASOURCE_ID    |
      | Subject            | AT_DATASOURCE_ID    |
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Subject" from dropdown list with name: "AT_DATASOURCE_ID"
    And I see following values in dropdown field
      | VALUE                                                      | DROPDOWN FIELD NAME |
      | Delta Corporate Subject Name against DJ App Sanct ENT Full | REASON_GROUP_DEF_ID |
      | Delta Corporate Subject Name against DJ ENT Full           | REASON_GROUP_DEF_ID |
      | Delta Corporate Subject Name against WC App Sanct ENT Full | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against DJ App Sanct IND Full  | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against DJ IND Full            | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against DJ PEP HR Full         | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against DJ PEP SR Full         | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against DJ RCA Full            | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC App Sanct IND Full  | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC IND Full            | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC PEP HR Full         | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC PEP SR Full         | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC RCA HR Full         | REASON_GROUP_DEF_ID |
      | Delta Personal Subject Name against WC RCA SR Full         | REASON_GROUP_DEF_ID |
      | Full Corporate Subject Name against DJ App Sanct ENT Delta | REASON_GROUP_DEF_ID |
      | Full Corporate Subject Name against DJ ENT Delta           | REASON_GROUP_DEF_ID |
      | Full Corporate Subject Name against WC App Sanct ENT Delta | REASON_GROUP_DEF_ID |
      | Full Corporate Subject Name against WC ENT Delta           | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against DJ App Sanct IND Delta  | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against DJ IND Delta            | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against DJ PEP HR Delta         | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against DJ PEP SR Delta         | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against DJ RCA Delta            | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC App Sanct IND Delta  | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC IND Delta            | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC PEP HR Delta         | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC PEP SR Delta         | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC RCA HR Delta         | REASON_GROUP_DEF_ID |
      | Full Personal Subject Name against WC RCA SR Delta         | REASON_GROUP_DEF_ID |
      | Subject name against EU list                               | REASON_GROUP_DEF_ID |
      | Subject name against HM Treasury                           | REASON_GROUP_DEF_ID |
      | Subject name against OFAC list                             | REASON_GROUP_DEF_ID |
      | Subject name against UN list                               | REASON_GROUP_DEF_ID |
    And I select value: "AML" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "ASOP" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "Compliance" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "None" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "Other" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "Payment Operations" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "SSU" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I select value: "Sanctions" from multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I confirm value: "Transaction Filtering" is not available in multi-choice dropdown list with name: "REASON_CHECK_REASON"
    And I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | Active   | ACTIVE_FLAG         |
      | Inactive | ACTIVE_FLAG         |
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I see following values in dropdown field
      | DROPDOWN FIELD NAME | VALUE                   |
      | STATUS_ID           | Awaiting Information    |
      | STATUS_ID           | Compliance Confirmation |
      | STATUS_ID           | Escalation Requested    |
      | STATUS_ID           | Information Requested   |
      | STATUS_ID           | Linked                  |
      | STATUS_ID           | New                     |
      | STATUS_ID           | No Response             |
      | STATUS_ID           | Referred                |
      | STATUS_ID           | Reject Requested        |
      | STATUS_ID           | Release Requested       |
      | STATUS_ID           | Reopened                |
      | STATUS_ID           | Suspected               |
      | STATUS_ID           | Under Investigation     |
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME            |
      | Yes   | SNB_INFORMATION_REQUESTED_FLAG |
      | No    | SNB_INFORMATION_REQUESTED_FLAG |

    And I wait for end of the processing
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