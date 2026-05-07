#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-e2eRejectRelease -Dheadless=false


@snb_apps_93
@snb_apps_93_2.02.0
@snb_apps_93_2.03.0
@SSSMP1VUIO-e2eRejectRelease
@snb_apps_93_005
@SSSMP1VUIO-e2e

Feature: e2e NAT TC (Reject + Release) Second Response on two alerts from the same transaction (MQ Queue)
  #THIS FEATURES COVERS TICKETS:
  # 2267: MVP Create e2e NAT TC (Reject + Release Use Case) 2nd resp for MG message (MONEYGRAM-IN-SNB sequence) for transactions with multiple alerts
  # 2276: MVP Create e2e NAT TC (Reject + Release Use Case) 2nd resp for QP msg (QUICKPAY-IN-SNB sequence) for transactions with multiple alerts
  # 2277: MVP Create e2e NAT TC (Reject + Release Use Case) 2nd resp for QP msg (QUICKPAY-RMT-IN-SNB sequence) for transactions with multiple alerts
  # 2261: MVP Create e2e NAT TC (Reject + Release Use Case) 2nd resp for BT message (BANKTRADE-UF-IN-SNB sequence) for transactions with multiple alerts
  # 2284: MVP Create e2e NAT TC 2nd resp for SarieMT msg (SARIE-IN-SNB sequence) for transactions with multiple alerts (Reject + Release Use Case)
  # 2285: MVP Create e2e NAT TC 2nd resp for SarieMT msg (SARIE-PE-IN-SNB sequence) for transactions with multiple alerts (Reject + Release Use Case)
  # 2292: MVP Create e2e NAT TC 2nd resp for SwiftMT msg (SWIFT-IN sequence) for transactions with multiple alerts (Reject + Release Use Case)
  # 2293: MVP Create e2e NAT TC 2nd resp for SwiftMT msg (SWIFT-PE-IN-SNB sequence) for transactions with multiple alerts (Reject + Release Use Case)
  # 2047: Create e2e NAT TC 1st response for a SWIFT_MT msg
  # 2747: MVP Create e2e NAT TC (Reject + Release Use Case) 2nd resp for Neo Indonesia message (NEO_PAYMENT_HUB_NUSUK sequence) for transactions with multiple alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check if RT messages sent from MQ are properly processed to generate alerts, send to final status and send 2nd Response message
    When I prepare an unique WLM TF messages from SVN file "<XML File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<Incoming Queue>"
    And I save WLM TF responses for previously sent messages from queue "<1st Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  #REJECT FIRST ALERT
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
    And I filter results by "Type/Sub-Type" column with "<1st Alert Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<2nd Response Queue>"
   #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
   #MAKING Request Reject ON ALERT
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Execute Reject action
    And I select key action type: "Reject"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I confirm there is no second response on queue "<2nd Response Queue>"
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "<Output Path No Response>"
    And I confirm there is no second response for remembered unique message id in file "<Output Path No Response>"
         #Check Transaction status not updated
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Open" in the "Response" column

  #RELEASE SECOND ALERT
    When I clear the message queue "<2nd Response Queue>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Alert ID        | W%         |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "<2nd Alert Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
   #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<2nd Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
   #MAKING Request Release ON ALERT
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<2nd Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<2nd Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    #Execute Release action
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
    And I wait here for: "5" seconds
    And I assert that I can see any element with the following texts
      | No records found |

     #Check Transaction status updated to Failed  <---Existing block
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Failed" in the "Response" column

     #Check second response after alert is Released
    And I save the WLM TF response on queue "<2nd Response Queue>"
    And I save the response to file "<Output Path>"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "<Output Path>"
    Then I am logging out

    Examples:
      | XML File                                 | Incoming Queue     | 1st Response Queue | 2nd Response Queue | Output Path                                       | 1st Alert Domain   | 1st Alert Domain Investigator Group   | 1st Alert Domain Supervisor Group   | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | Output Path No Response                           |
      | SWIFT_IN_2ALERTS_TESTDATA.xml            | BESS.IN            | BESS.OUT.1         | BESS.OUT.2         | testFiles/MxMessages/SWIFTINMessage.xml.out       | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SWIFTINMessage.xml.out       |
      | SWIFT_PE_IN_2ALERTS_TESTDATA.xml         | TCS_PE.IN          | TCS_PE.OUT.1       | TCS_PE.OUT.2       | testFiles/MxMessages/SWIFTPEINMessage.xml.out     | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SWIFTINMessage.xml.out       |
      | MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml    | QPMG.IN            | QPMG.OUT.1         | QPMG.OUT.2         | testFiles/MxMessages/MONEYGRAMINMessage.xml.out   | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/MONEYGRAMINMessage.xml.out   |
      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml     | QPMG.IN            | QPMG.OUT.1         | QPMG.OUT.2         | testFiles/MxMessages/QuickPayINMessage.xml.out    | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/QuickPayINMessage.xml.out    |
      | QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml | QPR.IN             | QPR.OUT.1          | QPR.OUT.2          | testFiles/MxMessages/QuickPayRMTINMessage.xml.out | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/QuickPayRMTINMessage.xml.out |
      | BANKTRADE_UF_IN_2ALERTS_TESTDATA.xml     | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | SSS.TO.BTS.FINAL   | testFiles/MxMessages/BANKTRADEUFINMessage.xml.out | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/BANKTRADEUFINMessage.xml.out |
      | SARIE_IN_SNB_2ALERTS_TESTDATA.xml        | BESS.IN            | BESS.OUT.1         | BESS.OUT.2         | testFiles/MxMessages/SARIEINMessage.xml.out       | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SARIEINMessage.xml.out       |
      | SARIE_PE_IN_SNB_2ALERTS_TESTDATA.xml     | TCS_PE.IN          | TCS_PE.OUT.1       | TCS_PE.OUT.2       | testFiles/MxMessages/SARIEPEINMessage.xml.out     | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SARIEPEINMessage.xml.out     |


  Scenario Outline: A negative test to check that a SWIFT MT message with no HIT will not create a HIT and that no alert is generated
    When I prepare a unique WLM TF messages from SVN file "<XML File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<Incoming Queue>"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "<1st Response Queue>" in memory
    Then I confirm NOHIT for unique messages Id from stored responses in memory

    Examples:
      | XML File                    | Incoming Queue | 1st Response Queue |
      | SWIFT_IN_NoHIT_TESTDATA.xml | BESS.IN        | BESS.OUT.1         |


  Scenario Outline: A test to check if RT messages sent from SOAP are properly processed to generate alerts
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "<1st Alert Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<2nd Response Queue>"
  #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
  #MAKING Request Reject ON ALERT
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
   #Execute Reject action
    And I select key action type: "Reject"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "<Output Path No Response>"
    And I confirm there is no second response for remembered unique message id in file "<Output Path No Response>"
        #Check Transaction status not updated
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    #And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID number 1 in the Message Id field
    And I should see "Open" in the "Response" column
    When I clear the message queue "<2nd Response Queue>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Alert ID        | W%         |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "<2nd Alert Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
  #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "<2nd Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
  #MAKING Request Release ON ALERT
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<2nd Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<2nd Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
   #Execute Release action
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
    And I search for the remembered transaction ID number 1 in the Message Id field
    And I wait for end of the processing
    And I assert that I can see any element with the following texts
      | No records found |
    #Check Transaction status updated to Failed  <---Existing block
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID number 1 in the Message Id field
    And I should see "Failed" in the "Response" column
    #Check second response after alert is Released
    And I save the WLM TF response on queue "<2nd Response Queue>"
    And I save the response to file "<Output Path>"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "<Output Path>"
    Then I am logging out

    Examples:
      | XML SOAP File                       | 2nd Response Queue | Output Path                                      | 1st Alert Domain | 1st Alert Domain Investigator Group | 1st Alert Domain Supervisor Group | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | Output Path No Response                          |
      | NUSUK_SNB_2ALERTS_TESTDATA_SOAP.xml | NUSUK.OUT.2        | testFiles/MxMessages/NeoIndonesiaMessage.xml.out | AML              | AML Investigator Group              | AML Supervisor Group              | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/NeoIndonesiaMessage.xml.out |