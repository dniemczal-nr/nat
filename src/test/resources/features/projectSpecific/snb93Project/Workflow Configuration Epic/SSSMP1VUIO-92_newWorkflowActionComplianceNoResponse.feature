#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-92 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

@background

# Yaro and Radek turning off as config not yet implemented and its descoped from the sprint
#@snb_apps_93
@snb_apps_93_1.1.0
#@SSSMP1VUIO-92

Feature: SSSMP1VUIO-92 New action: Compliance No Response

  Background:
    Given I open NetReveal Environment

Scenario Outline: Test for new workflow action Compliance No Response
  When I log into NetReveal as "<users>"
  And I am on Main Menu
  And I open menu item: "Group Work->All Alerts"
  And I click button with label: "Select View"
  And I click on link with text: "Watch List Manager"
  And I am searching for alert with ID "W%" on all alerts page
  And I filter results by "Type/Sub-Type" column with "Payment Operations" value
  And I filter results by "Status" column with "New" value
  And I select the first not locked Wlm Alert on the All Alerts Page
  #Execute Assign action
  And I select key action type: "Assign"
  And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
  And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
  And I add and save comment on the Reason and Comment page
  And I assert that Alert status is "Under Investigation"
  #Execute Request Information action
  And I select key action type: "Request Information"
  And I select value: "Query Team Group" from dropdown list with name: "GROUP_ID"
  And I click button with label: "Search"
  And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
  And I add and save comment on the Reason and Comment page staying on the current Alert
  And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
  And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
  And I click element by id: "Save"
  And I assert that Alert status is "Information Requested"
  #Execute Compliance No Response action
  And I select key action type: "Compliance No Response"
  And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
  And I add and save comment on the Reason and Comment page
  And I assert that Alert status is "Compliance Confirmation"
  #Audit log verification
  And I navigate to "Audit Log" tab on TF Alert Details Page
  Then I assert that following action: "Compliance No Response" is present on Alert Audit Log page
  Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
  Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
  Then I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
  Then I assert that following reason: "Information Received" is present on Alert Audit Log page
  Then I assert that following domain: "Payment Operations" is present on Alert Audit Log page

  Examples:
  |users|
  |admin|