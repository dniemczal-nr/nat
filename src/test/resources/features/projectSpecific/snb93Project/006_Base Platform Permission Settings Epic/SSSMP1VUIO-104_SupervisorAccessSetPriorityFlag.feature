#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-104 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-104
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-104-Test Supervisors Permission For Priority Flag. Negative Test For Investigators.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test Supervisors Access to Set Priority Flag
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And And I select value: "Yes" from dropdown list name: "SNB_PRIORITY_FLAG" in the popup with id: "SNB_WLM_Priority_Popup"
    And I input text: "Autotest comment" into comment field with id: "SNB_WLM_Priority_Popup__SNB_WLM_Priority_Comment" in popup with id: "SNB_WLM_Priority_Popup"
    And I click element by id: "SNB_WLM_Priority_PopupSNB_WLM_Priority_Popup_Save0"


    Examples:
      | users                  | 
      | aml_supervisor         |
      | ssu_supervisor         |
      | payment_ops_supervisor |
      | compliance_supervisor  |
  
  
  Scenario Outline: Negative Test Investigators Access.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I assert that button with name: "Save" is greyed out

    Examples:
      | users                    |
      | aml_investigator         |
      | ssu_investigator         |
      | payment_ops_investigator |
      | compliance_investigator  |
    