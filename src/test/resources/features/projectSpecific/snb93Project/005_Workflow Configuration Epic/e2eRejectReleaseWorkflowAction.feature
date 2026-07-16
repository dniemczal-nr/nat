#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-e2eRejectRelease -Dheadless=false


@snb_apps_93
@snb_apps_93_2.02.0
@snb_apps_93_2.03.0
@SSSMP1VUIO-e2eRejectRelease
@snb_apps_93_005
@SSSMP1VUIO-e2e

@DomainSanity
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
  # 2981: Create e2e NAT TC (Reject + Release Use Case) 2nd resp for BPS message (SARIE-MX-BPS sequence) for transactions with multiple alerts - sent over SOAP to RT3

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
      | Type/Sub-Type   | <1st Alert Domain> |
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
      | Type/Sub-Type   | <2nd Alert Domain> |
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
      | Type/Sub-Type   | <1st Alert Domain> |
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
      | Type/Sub-Type   | <2nd Alert Domain> |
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

  # =====================================================================================
  # SSSMP1VUIO-2981: Reject + Release 2nd response for a BPS message (SARIE-MX-BPS sequence)
  # for a transaction with multiple alerts. The payment MUST be sent over SOAP (not MQ) and,
  # for the BPS sequence, it is routed to the RT3 endpoint.
  # Flow: 1 payment -> 2 alerts (Payment Operations + SSU). Reject alert X first (transaction
  # stays Open, no 2nd response), then Release alert Y (transaction updated to Failed, removed
  # from Active Transactions, still present on All Transactions, 2nd response APPROVED).
  # =====================================================================================
#  @SSSMP1VUIO-2981
#  Scenario Outline: 2981 BPS Reject+Release - A test to check if RT messages sent from SOAP to RT3 are properly processed to generate alerts
#    When I send messages via SOAP API from files to RT3 and return with "HIT" and remember transaction IDs
#      | <XML SOAP File> |
#    And I clear the message queue "<2nd Response Queue>"
#    And I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value      |
#      | Active/Inactive | Active     |
#      | Status          | New        |
#      | Date From       | 01/05/2009 |
#      | Message ID      | remembered |
#      | Type/Sub-Type   | <1st Alert Domain> |
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    And I clear the message queue "<2nd Response Queue>"
#  #MAKING ASSIGN ACTION ON ALERT
#    And I select key action type: "Assign"
#    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
#    And I add and save comment on the Reason and Comment page
#    And I assert that Workflow completion success message is visible on Alert Details Page
#  #MAKING Request Reject ON ALERT
#    And I select key action type: "Request Reject"
#    And I select value: "Others" from dropdown list with name: "REASON_CODE"
#    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
#    And I click button with label: "Search"
#    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
#    And I assert that Alert status is "Reject Requested"
#   #Execute Reject action
#    And I select key action type: "Reject"
#    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
#    And I click radio button with label: "Stay on this alert"
#    And I click button with label: "Save"
#    And I click button with label: "Confirm"
#    And I assert that Alert status is "Rejected"
#    And I save all WLM TF responses on queue "<2nd Response Queue>"
#    And I save all responses to file "<Output Path No Response>"
#    And I confirm there is no second response for remembered unique message id in file "<Output Path No Response>"
#        #Check Transaction status not updated (alert X Rejected -> transaction stays Open on Active Transactions)
#    And I am on Main Menu
#    And I open menu item: "Group Work->Transaction Worklist"
#    And I wait for end of the processing
#    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
#    And I search for the remembered transaction ID number 1 in the Message Id field
#    And I should see "Open" in the "Response" column
#    When I clear the message queue "<2nd Response Queue>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value      |
#      | Alert ID        | W%         |
#      | Active/Inactive | Active     |
#      | Status          | New        |
#      | Date From       | 01/05/2009 |
#      | Message ID      | remembered |
#      | Type/Sub-Type   | <2nd Alert Domain> |
#    And I select the first not locked Wlm Alert on the All Alerts Page
#  #MAKING ASSIGN ACTION ON ALERT
#    And I select key action type: "Assign"
#    And I search and select for "%System User%" user in "<2nd Alert Domain Investigator Group>" group on the Search EIM User Page
#    And I add and save comment on the Reason and Comment page
#    And I assert that Workflow completion success message is visible on Alert Details Page
#  #MAKING Request Release ON ALERT
#    And I select key action type: "Request Release"
#    And I select value: "Others" from dropdown list with name: "REASON_CODE"
#    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I select value: "<2nd Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
#    And I click button with label: "Search"
#    And I search and select for "%System%" user in "<2nd Alert Domain Supervisor Group>" group on the Search EIM User Page
#    And I assert that Alert status is "Release Requested"
#   #Execute Release action
#    And I select key action type: "Release"
#    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
#    And I click radio button with label: "Stay on this alert"
#    And I click button with label: "Save"
#    And I click button with label: "Confirm"
#    And I assert that Alert status is "Released"
#  #Check transaction deleted from Active Transactions
#    And I am on Main Menu
#    And I open menu item: "Group Work->Transaction Worklist"
#    And I wait for end of the processing
#    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
#    And I search for the remembered transaction ID number 1 in the Message Id field
#    And I wait for end of the processing
#    And I assert that I can see any element with the following texts
#      | No records found |
#    #Check Transaction status updated to Failed and still present on All Transactions tab
#    And I am on Main Menu
#    And I open menu item: "Group Work->Transaction Worklist"
#    And I wait for end of the processing
#    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
#    And I search for the remembered transaction ID number 1 in the Message Id field
#    And I should see "Failed" in the "Response" column
#    #Check second response after alert is Released is APPROVED
#    And I save the WLM TF response on queue "<2nd Response Queue>"
#    And I save the response to file "<Output Path>"
#    And I read the checks from the response file and confirm APPROVED for second <value> tags "<Output Path>"
#    Then I am logging out
#
#    Examples:
#      | XML SOAP File                          | 2nd Response Queue | Output Path                                    | 1st Alert Domain   | 1st Alert Domain Investigator Group   | 1st Alert Domain Supervisor Group   | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | Output Path No Response                        |
#      | SARIE_MX_BPS_2ALERTS_TESTDATA_SOAP.xml | BPS.OUT            | testFiles/MxMessages/SARIEMXBPSMessage.xml.out | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SARIEMXBPSMessage.xml.out |

  # =====================================================================================
  # CONSOLIDATED (merged from SSSMP1VUIO-1406): Reject(SSU) + Release(AML) on two alerts
  # from a single generated MQ message (SNB.TO.NETREVEAL). Distinct entry mechanism.
  # =====================================================================================
  @SSSMP1VUIO-1406
  @ConsolidatedSanity
  Scenario: 1406 Reject+Release - A test to check if RT messages sent from file are properly processed to generate alerts
    When I prepare an unique WLM TF message from SVN file "SSSMP1VUIO-1406_testMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for unique message Id in file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"
    And I remember the transaction ID associated with unique message ID from the response file "testFiles/MxMessages/sanity/messages/1406mxMessage.xml.out"

  @SSSMP1VUIO-1406
  @ConsolidatedSanity
  Scenario Outline: 1406 Reject+Release - Move First Alert To Rejected And Check No Second Response Is Sent
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    #Check Transaction is present in Active Transactions and open it
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I open first Active Transaction on Transaction Worklist Page
    And I open Alert number "1" on Associated Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "SSU Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
     #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "SSU Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Execute Reject action
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
     #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
     #Check Transaction status did not change
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Open" in the "Response" column
     #Check no second response after alert is Rejected
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/1406noSecondResponse.xml.out"
    Then I confirm there is no second response for remembered unique message id in file "testFiles/MxMessages/1406noSecondResponse.xml.out"
    Then I am logging out
    Examples:
      | users | Action | Comment          | AuditFromStatus  | AuditToStatus | Reason | Domain |
      | admin | Reject | Autotest Comment | Reject Requested | Rejected      | Others | SSU    |

  @SSSMP1VUIO-1406
  @ConsolidatedSanity
  Scenario Outline: 1406 Reject+Release - Move Second Alert To Released Status, Check Transaction Updated And Check Second Response Sent
    When I log into NetReveal as "<users>"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I open first Active Transaction on Transaction Worklist Page
    And I open Alert number "2" on Associated Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Execute Request Release action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
      #Execute Release action
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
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
     #Check Transaction status updated to Failed
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Failed" in the "Response" column
     #Check transaction deleted from Active Transactions
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I wait here for: "3" seconds
    And I assert that I can see any element with the following texts
      | No records found |
    #Check second response after alert is Rejected
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/1406secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/1406secondResponse.xml.out"
    Then I am logging out
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | AML    |

  # =====================================================================================
  # CONSOLIDATED (merged from SSSMP1VUIO-2271): Reject + Release for PreScreening message
  # via RT2 (PRE_SCREENING_SEQ-SNB). Distinct entry mechanism (RT2 + Transaction Worklist).
  # =====================================================================================
  @SSSMP1VUIO-2271
  @ConsolidatedSanity
  Scenario Outline: PS Reject+Release - A test to check if RT messages sent from file are properly processed to generate alerts
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |

    Examples:
      | XML SOAP File                |
      | PRESCREENING_2Alerts_RT2.xml |

  @SSSMP1VUIO-2271
  @ConsolidatedSanity
  Scenario Outline: PS Reject+Release - Move First Alert To Reject Status And Check No Second Response Is Sent
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    #Check Transaction is present in Active Transactions and open it
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I open first Active Transaction on Transaction Worklist Page
    And I open Alert number "1" on Transaction Worklist Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "SSU Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
     #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "SSU Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Execute Reject action
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
     #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
     #Check Transaction status did not change
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Open" in the "Response" column
     #Check no second response after alert is Released
    Then I confirm there is no second response for remembered unique message id on queue "PS.OUT.1"
    Then I am logging out
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain |
      | admin | Reject  | Autotest Comment | Reject Requested  | Rejected      | Others | SSU    |

  @SSSMP1VUIO-2271
  @ConsolidatedSanity
  Scenario Outline: PS Reject+Release - Move Second Alert To Released Status, Check Transaction Updated And Check Second Response Sent
    When I log into NetReveal as "<users>"
    And I clear the message queue "PS.OUT.1"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I open first Active Transaction on Transaction Worklist Page
    And I open Alert number "2" on Transaction Worklist Page
      #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
      #Execute Request Release action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
      #Execute Release action
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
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
     #Check Transaction status updated to Failed
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Failed" in the "Response" column
     #Check transaction deleted from Active Transactions
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I wait here for: "3" seconds
    And I assert that I can see any element with the following texts
      | No records found |
      #Check second response after alert is Released
    And I save all WLM TF responses on queue "PS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/2271secondResponse.xml.out"
    Then I read the checks from the response file and confirm APPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/2271secondResponse.xml.out"
    Then I am logging out
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | AML    |

