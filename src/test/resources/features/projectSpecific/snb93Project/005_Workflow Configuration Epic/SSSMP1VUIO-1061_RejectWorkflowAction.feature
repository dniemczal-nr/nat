 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1061 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 @Background
 @snb_apps_93
 @snb_apps_93_1.8.0
 @SSSMP1VUIO-1061
 @snb_apps_93_005
 @POLIGON

 Feature: SSSMP1VUIO-1061 New action Reject: From Reject Requested to Rejected

   Background:
     Given I open NetReveal Environment

   Scenario: Prepare test message
     When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
       | SSSMP1VUIO-1061_SOAP1.xml |

   Scenario Outline: 2-Test transaction status on All alerts matching screen - Failed/Rejected status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Alert ID        | W%         |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Message ID      | remembered |
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
     And I select key action type: "Assign"
     And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Reject ON ALERT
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
     And I wait here for: "2" seconds
     And I click button with label: "Confirm"
     And I assert that Alert status is "Rejected"
    #Ensure transaction status is updated to Failed this transaction
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I wait here for: "2" seconds
     And I am clearing search criteria on All Alerts Page
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field      | value      |
       | Alert ID   | W%         |
       | Message ID | remembered |
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     And I filter results by "Status" column with "Rejected" value
     Then I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
     And I filter results by "Type/Sub-Type" column with "AML" value
     And I filter results by "Status" column with "New" value
     And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
     And I select key action type: "Assign"
     And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Reject ON ALERT
     And I select key action type: "Request Reject"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Reject Requested"
     #Execute Reject action
     And I hove over Key Actions button
     And I select key action type: "Reject"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I wait here for: "2" seconds
     And I click button with label: "Confirm"
     And I assert that Alert status is "Rejected"
    #Ensure transaction status is updated to Failed this transaction
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field             | value      |
       | Alert ID          | W%         |
       | Active/Inactive   | Inactive   |
       | Status            | Rejected   |
       | Message ID Filter | remembered |
     And I see value: "Failed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"

     Examples:
       | users |
       | admin |