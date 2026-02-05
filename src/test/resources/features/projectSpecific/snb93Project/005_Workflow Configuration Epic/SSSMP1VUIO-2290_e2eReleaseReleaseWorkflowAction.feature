#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@SSSMP1VUIO-2290 -Dheadless=false

 @Background
 @snb_apps_93
 @snb_apps_93_2.1.0
#  Disabled as its covered by SSSMP1VUIO-e2eReleaseRelease
 @SSSMP1VUIO-2290
# @snb_apps_93_005

 Feature: SSSMP1VUIO-2290 Second Response From New to Released on two alerts from the same transaction

   Background:
     Given I open NetReveal Environment

   Scenario Outline: A test to check if RT messages sent from file are properly processed to generate alerts
     When I prepare a raw WLM TF message from SVN file "<XML File>"
     And I clear the message queue "<2nd Response Queue>"
     And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
     And I wait for end of the processing
     And I save the WLM TF response on queue "<1st Response Queue>"
     And I save the response to file "<Output Path>"
     And I read the checks from the response file and confirm HIT for first <value> tags "<Output Path>"
     And I remember the transaction ID from the response file "<Output Path>"

Examples:
     | XML File                                                 | Output Path                                     | 2nd Response Queue  | 1st Response Queue  |
     | SSSMP1VUIO-2045_SWIFTMTtestmessage_e2e_2alerts.xml       | testFiles/MxMessages/SWIFTMTMessage.xml.out    | BESS.OUT.2          | BESS.OUT.1          |
#     | SSSMP1VUIO-2266_MONEYGRAMtestmessage_e2e_2alerts.xml     | testFiles/MxMessages/MONEYGRAMINMessage.xml.out  | BESS.OUT.2          | BESS.OUT.1          |

  Scenario Outline: 2-Test transaction status on All alerts matching screen - Released status
    When I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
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
    And I clear the message queue "<2nd Response Queue>"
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
    #Execute Release action
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I confirm there is no second response on queue "<2nd Response Queue>"
         #Check Transaction status not updated
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Open" in the "Response" column

    Examples:
      | 2nd Response Queue  |
      | BESS.OUT.2          |
#      | BESS.OUT.2          |


  Scenario Outline: 3-Test transaction status on All alerts matching screen - Released status
    When I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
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
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"

   #Check transaction deleted from Active Transactions
   And I am on Main Menu
   And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
   And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
   And I search for the remembered transaction ID in the Message Id field
   And I wait for end of the processing
   And I assert that I can see any element with the following texts
     | No records found |

     #Check Transaction status updated to Passed  <---Existing block
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Passed" in the "Response" column

     #Check second response after alert is Released
     And I wait for end of the processing
     And I save the WLM TF response on queue "<2nd Response Queue>"
     And I save the response to file "<Output Path>"
     And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "<Output Path>"

    Examples:
      | 2nd Response Queue  | Output Path                                     |
      | BESS.OUT.2          | testFiles/MxMessages/SWIFTMTMessage.xml.out    |
#      | BESS.OUT.2          | testFiles/MxMessages/MONEYGRAMINMessage.xml.out  |