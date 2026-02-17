#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1115 -Dheadless=false
 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1115 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 
 @snb_apps_93
 @snb_apps_93_1.2.0
 @SSSMP1VUIO-1115
 @snb_apps_93_005

 Feature: SSSMP1VUIO-1115 New action Release: From Release Requested to Released

   Background:
     Given I open NetReveal Environment

   Scenario Outline: New Release action From Release Requested to Released
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Date From       | 01/05/2009 |
       | Alert ID        | %W%        |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Data Source     | SarieMX            |
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
#     And I filter results by "Data source" column with "SarieMX" value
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
     And I see following values in dropdown field
       | VALUE                                                   | DROPDOWN FIELD NAME |
       | No sanctions concern                                    | REASON_CODE         |
       | No match between the watchperson and the party involved | REASON_CODE         |
       | No concern after reviewing the provided information     | REASON_CODE         |
       | Others                                                  | REASON_CODE         |
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I wait for end of the processing
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"
       #Audit log verification
     And I navigate to "Audit Log" tab on TF Alert Details Page
     Then I assert that following action: "<Action>" is present on Alert Audit Log page
     Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
     Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
     Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
     Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
     Then I assert that following domain: "<Domain>" is present on Alert Audit Log page

     Examples:
       | users | Action         | Comment          | AuditFromStatus     | AuditToStatus    | Reason | Domain             |
       | admin | Release        | Autotest Comment | Release Requested   | Released         | Others | Payment Operations |
   
   Scenario Outline: New Release action From Release Requested to Released with GenericTransaction data source
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value  |
       | Alert ID        | W%     |
       | Active/Inactive | Active |
       | Status          | New    |
       | Data Source     | GenericTransaction |
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     And I filter results by "Realtime Message ID" column with "<realtimeMessageId>" value
     And I select the first not locked Wlm Alert on the All Alerts Page
    # MAKING ASSIGN ACTION ON ALERT
     And I select key action type: "Assign"
     And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    # MAKING Request Release ON ALERT
     And I select key action type: "Request Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Release Requested"
    # Execute Release action
     And I hove over Key Actions button
     And I select key action type: "Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I wait for end of the processing
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"
    # Ensure transaction status is updated to Failed this transaction
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value    |
       | Alert ID        | W%       |
       | Active/Inactive | Inactive |
       | Status          | Released |
       | Data Source     | GenericTransaction |
     And I filter results by "Realtime Message ID" column with "<realtimeMessageId>" value
     And I see value: "Passed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    # Check second response after alert is Released
     And I wait for end of the processing
     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
     And I save the response to file "testFiles/MxMessages/secondResponse.xml.out"
     And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/secondResponse.xml.out"
     
     Examples:
       | users | realtimeMessageId | Comment       |
       | admin | AUTO_PACS008%     | Released test |