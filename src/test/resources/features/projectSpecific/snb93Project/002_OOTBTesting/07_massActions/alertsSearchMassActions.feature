#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@Permission-OOTB
@snb_apps_93_1.3.0
@snb_apps_93_002

Feature:  OOTB - Mass Actions - Add Note, Task, Email, Notification and Export CSV

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user sees Mass Action and Export to CSV buttons on All Alerts and My Alerts screens
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I assert that I can see any element with the following ids
      | SNB_WLM_AlertsSearchResultsEIM__AlertsList_AddNote_Popup1_spanicon          |
      | SNB_WLM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon                |
      | SNB_WLM_AlertsSearchResultsEIM_MyAlert_Email_33_spanicon                    |
      | SNB_WLM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon                    |
      | SNB_WLM_AlertsSearchResultsSNB_WLM_AlertsSearchResultsExpToExcel10_spanicon |
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I assert that I can see any element with the following ids
      | SNB_WLM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup10_spanicon  |
      | SNB_WLM_MyAlertsSearchResultsEIM_SendNotificationLinkAlerts20_spanicon |
      | SNB_WLM_MyAlertsSearchResultsEIM_MyAlert_Email30_spanicon              |
      | SNB_WLM_MyAlertsSearchResultsEIM_CreateNewTask40_spanicon              |
      | SNB_WLM_MyAlertsSearchResultsSNB_WLM_MyAlertsExport10_spanicon         |
    Then I am logging out

    Examples:
      | user                        |
      | aml_investigator            |
      | aml_supervisor              |
      | payment_ops_investigator    |
      | payment_ops_supervisor      |
      | compliance_investigator     |
      | compliance_supervisor       |
      | ssu_investigator            |
      | ssu_supervisor              |
      | legal_supervisor            |
      | outgoing_coll_investigator  |
      | outgoing_coll_supervisor    |
      | inward_lg_investigator      |
      | inward_lg_supervisor        |
      | incoming_coll_investigator  |
      | incoming_coll_supervisor    |
      | import_lc_investigator      |
      | outward_lg_investigator     |
      | outward_lg_supervisor       |
      | import_lc_supervisor        |
      | export_lc_investigator      |


