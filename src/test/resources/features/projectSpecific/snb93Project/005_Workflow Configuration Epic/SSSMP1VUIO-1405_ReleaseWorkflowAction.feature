 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1061 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 @Background
 @snb_apps_93
 @snb_apps_93_1.9.0
 @SSSMP1VUIO-1405
 @snb_apps_93_005


 Feature: SSSMP1VUIO-1405 Second Response From New to Released on two alerts from the same transaction

   Background:
     Given I open NetReveal Environment

   Scenario: 1-Prepare test message
     When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1405_Generate2Alerts.xml"
     And I clear the message queue "SNB.FROM.NETREVEAL.1"
     And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
     And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
     And I save the responses to file "testFiles/MxMessages/sanity/messages/1405mxMessage.xml.out"
     And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/1405mxMessage.xml.out"
     Then I clear the message queue "SNB.FROM.NETREVEAL.1"


   Scenario Outline: 2-Test transaction status on All alerts matching screen - Released status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field                    | value              |
       | Alert ID                 | W%                 |
       | Active/Inactive          | Active             |
       | Status                   | New                |
     And I filter results by "Realtime Message ID" column with "1405_AUTO%" value
     And I filter results by "Type/Sub-Type" column with "Payment Operations" value
     And I select the first not locked Wlm Alert on the All Alerts Page
     And I wait here for: "2" seconds
    #MAKING ASSIGN ACTION ON ALERT
     When I select key action type: "Assign"
     And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
     When I select key action type: "Request Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Release Requested"
     Then I clear the message queue "SNB.FROM.NETREVEAL.1"
     #Execute Release action
     When I hove over Key Actions button
     And I select key action type: "Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I wait here for: "2" seconds
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"
     And I wait here for: "5" seconds
     And I confirm there is no second response on queue "SNB.FROM.NETREVEAL.1"
#     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
#     And I save the response to file "testFiles/MxMessages/1405secondResponse1.xml.out"
#     And I confirm the second response is null

     Examples:
       | users |
       | admin |

   Scenario Outline: 3-Test transaction status on All alerts matching screen - Released status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"

     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field                    | value              |
       | Alert ID                 | W%                 |
       | Active/Inactive          | Active             |
       | Status                   | New                |
     And I filter results by "Realtime Message ID" column with "1405_AUTO%" value
     And I filter results by "Type/Sub-Type" column with "SSU" value
     And I select the first not locked Wlm Alert on the All Alerts Page
     And I wait here for: "2" seconds
    #MAKING ASSIGN ACTION ON ALERT
     When I select key action type: "Assign"
     And I search and select for "%System User%" user in "SSU Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
     When I select key action type: "Request Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "SSU Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Release Requested"
     #Execute Release action
     And I hove over Key Actions button
     And I select key action type: "Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I wait here for: "2" seconds
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"
     And I wait here for: "5" seconds
     And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
     Then I save the response to file "testFiles/MxMessages/1405secondResponse2.xml.out"

     Examples:
       | users |
       | admin |