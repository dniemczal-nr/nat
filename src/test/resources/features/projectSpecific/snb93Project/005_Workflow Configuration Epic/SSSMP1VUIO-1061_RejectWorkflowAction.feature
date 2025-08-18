 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1061 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 @Background
 @snb_apps_93
 @snb_apps_93_1.8.0
 @SSSMP1VUIO-1061
 @snb_apps_93_005

 Feature: SSSMP1VUIO-1061 New action Reject: From Reject Requested to Rejected

   Background:
     Given I open NetReveal Environment

#   Scenario Outline: New Reject action From Reject Requested to Rejected
#     When I log into NetReveal as "<users>"
#     And I am on Main Menu
#     And I open menu item: "Group Work->All Alerts"
#     And I am providing and submitting a search criteria in WLM view on All Alerts:
#       | field           | value              |
#       | Date From       | 01/05/2009         |
#       | Alert ID        | %W%                |
#       | Active/Inactive | Active             |
#       | Status          | New                |
#       | Data Source     | SarieMX            |
#       | Type/Sub-Type   | Payment Operations |
#     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
##     And I filter results by "Data source" column with "SarieMX" value
#     Then I select the first not locked Wlm Alert on the All Alerts Page
#    #Execute Assign action
#     And I select key action type: "Assign"
#     And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
#     And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
#     And I add and save comment on the Reason and Comment page
#     And I assert that Alert status is "Under Investigation"
#  #Execute Request Reject action
#     And I select key action type: "Request Reject"
#     And I select value: "Others" from dropdown list with name: "REASON_CODE"
#     And I add and save comment on the Reason and Comment page staying on the current Alert
#     And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
#     And I click button with label: "Search"
#     And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
#     And I assert that Alert status is "Reject Requested"
#     #Execute Reject action
#     And I hove over Key Actions button
#     And I select key action type: "Reject"
#     And I see following values in dropdown field
#       | VALUE                                  | DROPDOWN FIELD NAME |
#       | No Response                            | REASON_CODE         |
#       | Incomplete beneficiary information     | REASON_CODE         |
#       | Incorrect beneficiary information      | REASON_CODE         |
#       | Incorrect remitter information         | REASON_CODE         |
#       | Incomplete remitter information        | REASON_CODE         |
#       | Due to internal policy                 | REASON_CODE         |
#       | Incomplete inquiry answers received    | REASON_CODE         |
#       | As per remitter request                | REASON_CODE         |
#       | As per beneficiary request             | REASON_CODE         |
#       | Incomplete documents received          | REASON_CODE         |
#       | Incorrect documents received           | REASON_CODE         |
#       | As per RM request                      | REASON_CODE         |
#       | Regulatory Requirements Non Compliance | REASON_CODE         |
#       | Others                                 | REASON_CODE         |
#     And I select value: "Others" from dropdown list with name: "REASON_CODE"
#     And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
#     And I click radio button with label: "Stay on this alert"
#     And I click button with label: "Save"
#     And I wait here for: "5" seconds
#     And I click button with label: "Confirm"
#     And I assert that Alert status is "Rejected"
#       #Audit log verification
#     And I navigate to "Audit Log" tab on TF Alert Details Page
#     Then I assert that following action: "<Action>" is present on Alert Audit Log page
#     Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
#     Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
#     Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
#     Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
#     Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
#     #Rejected By field verification
#     And I navigate to "Alert Details" tab on TF Alert Details Page
#     Then I see value: "System User" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_RejectedBy"
#
#     Examples:
#       | users | Action         | Comment          | AuditFromStatus     | AuditToStatus    | Reason | Domain             |
#       | admin | Reject         | Autotest Comment | Reject Requested    | Rejected         | Others | Payment Operations |


   Scenario: Prepare test message
#     When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1061_Generate2Alerts.xml"
     When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1061_Generate2Alerts.xml"
     And I clear the message queue "SNB.FROM.NETREVEAL.1"
     And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
     And I save the response to file "testFiles/MxMessages/sanity/messages/1061mxMessage.xml.out"

   Scenario Outline: 2-Test transaction status on All alerts matching screen - Failed/Rejected status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field                    | value              |
       | Alert ID                 | W%                 |
       | Active/Inactive          | Active             |
       | Status                   | New                |
       | Type/Sub-Type            | Payment Operations |
     And I filter results by "Realtime Message ID" column with "AUTO_2ALERTS_001" value
     And I select the first not locked Wlm Alert on the All Alerts Page
     And I wait here for: "2" seconds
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
     And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
     And I wait here for: "2" seconds
     And I get Message ID from main content on Alert Details Page
    #Ensure transaction status is updated to Failed this transaction
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I wait here for: "2" seconds
     And I am clearing search criteria on All Alerts Page
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field                    | value        |
       | Alert ID                 | W%           |
#    And I reset result view on All Alerts Page
     And I apply the following filters in WLM result view on All Alerts:
       | field             | value      |
       | Message ID Filter | remembered |
     And I filter results by "Realtime Message ID" column with "AUTO_2ALERTS_001" value
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     And I filter results by "Status" column with "Rejected" value
     Then I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
     And I filter results by "Type/Sub-Type" column with "AML" value
     And I filter results by "Status" column with "New" value
     And I select the first not locked Wlm Alert on the All Alerts Page
     And I wait here for: "2" seconds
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
     And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
     And I wait here for: "2" seconds
     And I get Message ID from main content on Alert Details Page
    #Ensure transaction status is updated to Failed this transaction
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field                    | value              |
       | Alert ID                 | W%                 |
       | Active/Inactive          | Inactive           |
       | Status                   | Rejected           |
       | Type/Sub-Type            | Payment Operations |
     And I apply the following filters in WLM result view on All Alerts:
       | field                      | value                |
       | Message ID Filter          | remembered           |
     And I filter results by "Realtime Message ID" column with "AUTO_2ALERTS_001" value
     And I see value: "Failed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"

     Examples:
       | users |
       | admin |