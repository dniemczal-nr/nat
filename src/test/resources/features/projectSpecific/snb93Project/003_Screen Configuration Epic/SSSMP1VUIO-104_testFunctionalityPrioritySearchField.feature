#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-104 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-104
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-104-Test functionality of Priority? search field. Test visibility of Priority pop up save button on Rejected/Released Alert statuses.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test functionality of Priority? search field
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
      | Status          | New                 |
      | Priority?       | Yes                 |
    And I assert that no Validation Error message is visible on All Alerts Page
    And I logout
    #Check My Alerts page
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click element by id: "outerSectionSNB_WLM_MyAlertsSearch"
    And I am providing and submitting a search criteria on My Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
      | Status          | New                 |
      | Priority?       | No                 |
    And I assert that no Validation Error message is visible on All Alerts Page

    Examples:
      | users                  | 
      | admin                  |


  Scenario Outline: Test visibility of Priority pop up save button on Rejected status.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
      | Status          | New                 |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Data source" column with "SarieMX" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
     #Execute Reject action
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    #Check if save button on Priority pop up is disabled
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I wait here for: "3" seconds
    And I assert that button with name: "Save" is greyed out

    Examples:
      | users | Comment  |
      | admin | Autotest |

  Scenario Outline: Test visibility of Priority pop up save button on Released status.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
      | Status          | New                 |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Data source" column with "SarieMX" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Release action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
     #Execute Release action
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    #Check if save button on Priority pop up is disabled
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I wait here for: "3" seconds
    And I assert that button with name: "Save" is greyed out

    Examples:
      | users |
      | admin |