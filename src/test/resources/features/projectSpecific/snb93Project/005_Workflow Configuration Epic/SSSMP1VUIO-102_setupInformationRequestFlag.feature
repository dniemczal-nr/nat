#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-102 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080


@snb_apps_93
@snb_apps_93_1.0.0
@SSSMP1VUIO-102
@snb_apps_93_005
# done thanks to Radek and Damian :-)

Feature: SSSMP1VUIO-102 Setup Information Request Flag

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Setup Information Request Flag
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Type/Sub-Type   | Payment Operations |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I am getting Alert ID from main content on Alert Details Page
    #MAKING ASSIGN ACTION ON ALERT
    And I wait for end of the processing
    And I select key action type: "<Action>"
    And I search and select for "System User" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
    And I wait for end of the processing
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "System User" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "Test message" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I enter value: "eimoutbound@localhost.com" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Test message" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I get and store snbInformationRequestedFlag
    And I assert that snbInformationRequestedFlag is as expected: "<snbInformationRequestedFlag>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
    And I maximise SEARCH MY ALERTS section
#    And I select value: "Yes" from dropdown list with name: "SNB_INFORMATION_REQUESTED_FLAG"
    And I am providing and submitting a search criteria on My Alerts:
      | field                  | value      |
      | Date From              | 01/01/2000 |
      | Alert ID               | remembered |
      | Information Requested? | Yes        |
    Then I select the first available alert on My Alerts Page

    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I select value: "No" from dropdown list with name: "SNB_INFORMATION_REQUESTED_FLAG"
    And I am providing and submitting a search criteria on My Alerts:
      | field                  | value      |
      | Date From              | 01/01/2000 |
      | Alert ID               | remembered |
      | Information Requested? | No         |
    And I assert that I can not go to Alert Details Page by clicking Alert Identifier

    Examples:
      | users | Action | snbInformationRequestedFlag | Action1             |
      | admin | Assign | Y                           | Request Information |
