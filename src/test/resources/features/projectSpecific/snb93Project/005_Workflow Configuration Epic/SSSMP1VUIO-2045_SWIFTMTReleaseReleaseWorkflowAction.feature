 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-2045 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
 #clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@SSSMP1VUIO-2045 -Dheadless=false

 @Background
 @snb_apps_93
 @snb_apps_93_2.1.0
 @SSSMP1VUIO-2045
 @snb_apps_93_005

 Feature: SSSMP1VUIO-2045 SWIFT MT Second Response From New to Released on two alerts from the same transaction

   Background:
     Given I open NetReveal Environment

#    Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
#      When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-2045_SWIFTMTtestmessage_e2e_2alerts.xml"
#      And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
#      And I wait here for: "5" seconds
#      And I save the WLM TF response on queue "BESS.OUT.1"
#      And I save the response to file "testFiles/MxMessages/sanity/messages/2045mxMessage.xml.out"
#      And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/2045mxMessage.xml.out"
#      And I remember the transaction ID from the response file "testFiles/MxMessages/sanity/messages/2045mxMessage.xml.out"


   Scenario: Prepare test message
     When I clear the message queue "BESS.OUT.2"
     And I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
       | SSSMP1VUIO-2045_SWIFTMTtestmessage_e2e_2alerts_SOAP.xml |
     And I confirm there is no second response on queue "BESS.OUT.2"


   Scenario Outline: 2-Test transaction status on All alerts matching screen - Released status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Date From       | 01/05/2009 |
       | Message ID      | remembered |
     And I filter results by "Type/Sub-Type" column with "AML" value
     And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
     When I select key action type: "Assign"
     And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
     When I select key action type: "Request Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Release Requested"
     Then I clear the message queue "BESS.OUT.2"
     #Execute Release action
     When I hove over Key Actions button
     And I select key action type: "Release"
    # And I select value: "Part of Beneficiary Name" from dropdown list with name: "REASON_CODE"
     And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"
     And I confirm there is no second response on queue "BESS.OUT.2"

     Examples:
       | users |
       | admin |

   Scenario Outline: 3-Test transaction status on All alerts matching screen - Released status
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"

     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Alert ID        | W%         |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Date From       | 01/05/2009 |
       | Message ID      | remembered |
     And I filter results by "Type/Sub-Type" column with "Compliance" value
     And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
     When I select key action type: "Assign"
     And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
     And I add and save comment on the Reason and Comment page
     Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
     When I select key action type: "Request Release"
     And I select value: "Others" from dropdown list with name: "REASON_CODE"
     And I add and save comment on the Reason and Comment page staying on the current Alert
     And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
     And I click button with label: "Search"
     And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
     And I assert that Alert status is "Release Requested"
     #Execute Release action
     And I hove over Key Actions button
     And I select key action type: "Release"
    # And I select value: "Part of Beneficiary Name" from dropdown list with name: "REASON_CODE"
     And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
     And I click radio button with label: "Stay on this alert"
     And I click button with label: "Save"
     And I click button with label: "Confirm"
     And I assert that Alert status is "Released"


           #Check second response after alert is Released
     And I wait here for: "5" seconds
     And I save the WLM TF response on queue "BESS.OUT.2"
     And I save the response to file "testFiles/MxMessages/2045secondResponse.xml.out"
     And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "testFiles/MxMessages/2045secondResponse.xml.out"


     #Check Transaction status updated to Failed
     And I am on Main Menu
     And I open menu item: "Group Work->Transaction Worklist"
     And I wait here for: "5" seconds
     And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
     And I search for the remembered transaction ID number 1 in the Message Id field
     And I should see "Passed" in the "Response" column

     #Check Transaction status updated to Failed  <---Existing block
     And I am on Main Menu
     And I open menu item: "Group Work->Transaction Worklist"
     And I wait here for: "5" seconds
     And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
     And I search for the remembered transaction ID number 1 in the Message Id field
     And I should see "Passed" in the "Response" column

     #Check transaction deleted from Active Transactions <----New Block
     And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
     And I search for the remembered transaction ID number 1 in the Message Id field
     And I wait here for: "5" seconds
     And I assert that I can see any element with the following texts
       | No records found |

     Examples:
       | users |
       | admin |


