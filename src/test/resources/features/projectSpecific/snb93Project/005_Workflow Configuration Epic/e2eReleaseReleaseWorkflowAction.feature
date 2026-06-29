#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-e2eReleaseRelease -Dheadless=false


@snb_apps_93
@snb_apps_93_2.02.0
@SSSMP1VUIO-e2eReleaseRelease
@snb_apps_93_005
@SSSMP1VUIO-e2e

  #THIS FEATURES COVERS TICKETS:
  # 2045/2090: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for SwiftMT message (SWIFT-IN sequence) for transactions with multiple alerts
  # 2259: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for BT msg (BANKTRADE-UF-IN-SNB sequence) for transactions with multiple alerts
  # 2266: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for MG message (MONEYGRAM-IN-SNB sequence) for transactions with multiple alerts
  # 2274: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for QP msg (QUICKPAY-IN-SNB sequence) for transactions with multiple alerts
  # 2275: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for QP msg (QUICKPAY-RMT-IN-SNB sequence) for transactions with multiple alerts
  # 2282: MVP Create e2e NAT TC 2nd resp for SarieMT msg (SARIE-IN-SNB sequence) for transactions with multiple alerts (Release + Release Use Case)
  # 2283: MVP Create e2e NAT TC 2nd resp for SarieMT msg (SARIE-PE-IN-SNB sequence) for transactions with multiple alerts (Release + Release Use Case)
  # 2291: MVP Create e2e NAT TC 2nd resp for SwiftMT msg (SWIFT-PE-IN-SNB sequence) for transactions with multiple alerts (Release + Release Use Case)
  # 2748: MVP Create e2e NAT TC (Release + Release Use Case) 2nd resp for Neo Indonesia  message (NEO_PAYMENT_HUB_NUSUK sequence) for transactions with multiple alerts

@DomainSanity
Feature: e2e NAT TC (Release + Release) Second Response on two alerts from the same transaction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check if RT messages sent from SOAP are properly processed to generate alerts, send to final status and send 2nd Response message
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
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
    #MAKING ASSIGN ACTION ON ALERT
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
    When I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    #Execute Release action
    And I select key action type: "Release"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "<Output Path No Response>"
    And I confirm there is no second response for remembered unique message id in file "<Output Path No Response>"

    #Check Transaction status not updated
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID number 1 in the Message Id field
    And I should see "Open" in the "Response" column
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
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "<2nd Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
    When I select key action type: "Request Release"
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

    #Check Transaction status updated to Passed  <---Existing block
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID number 1 in the Message Id field
    And I should see "Passed" in the "Response" column

    #Check second response after alert is Released
    And I save all WLM TF responses on queue "<2nd Response Queue>"
    And I save all responses to file "<Output Path>"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags for unique message Id in file "<Output Path>"
    Then I am logging out

    Examples:
      | XML SOAP File                                 | 2nd Response Queue | Output Path                                       | Output Path No Response                           | 1st Alert Domain   | 1st Alert Domain Investigator Group   | 1st Alert Domain Supervisor Group   | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group |
      | SWIFT_IN_2ALERTS_TESTDATA_SOAP.xml            | BESS.OUT.2         | testFiles/MxMessages/SWIFTINMessage.xml.out       | testFiles/MxMessages/SWIFTINMessage.xml.out       | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | SWIFT_PE_IN_SNB_2ALERTS_TESTDATA_SOAP.xml     | TCS_PE.OUT.2       | testFiles/MxMessages/SWIFTPEINMessage.xml.out     | testFiles/MxMessages/SWIFTPEINMessage.xml.out     | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | MONEYGRAM_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    | QPMG.OUT.2         | testFiles/MxMessages/MONEYGRAMINMessage.xml.out   | testFiles/MxMessages/MONEYGRAMINMessage.xml.out   | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml     | QPMG.OUT.2         | testFiles/MxMessages/QuickPayINMessage.xml.out    | testFiles/MxMessages/QuickPayINMessage.xml.out    | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA_SOAP.xml | QPR.OUT.2          | testFiles/MxMessages/QuickPayRMBINMessage.xml.out | testFiles/MxMessages/QuickPayRMBINMessage.xml.out | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | SARIE_PE_IN_SNB_2ALERTS_TESTDATA_SOAP.xml     | TCS_PE.OUT.2       | testFiles/MxMessages/SWIFTPEINMessage.xml.out     | testFiles/MxMessages/SWIFTPEINMessage.xml.out     | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              |
      | NUSUK_SNB_2ALERTS_TESTDATA_SOAP.xml           | NUSUK.OUT.2        | testFiles/MxMessages/NeoIndonesiaMessage.xml.out  | testFiles/MxMessages/NeoIndonesiaMessage.xml.out  | AML                | AML Investigator Group                | AML Supervisor Group                | SSU              | SSU Investigator Group              | SSU Supervisor Group              |

  Scenario Outline: A test to check if RT messages sent from MQ are properly processed to generate alerts, send to final status and send 2nd Response message
    When I prepare an unique WLM TF messages from SVN file "<XML File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<Incoming Queue>"
    And I save WLM TF responses for previously sent messages from queue "<1st Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  #RELEASE FIRST ALERT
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
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<2nd Response Queue>"
    #MAKING ASSIGN ACTION ON ALERT
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "<1st Alert Domain Investigator Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Release ON ALERT
    When I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "<1st Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "<1st Alert Domain Supervisor Group>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    #Execute Release action
    And I select key action type: "Release"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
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
    Then I am logging out

    Examples:
      | XML File                             | Incoming Queue     | 1st Response Queue | 2nd Response Queue | Output Path                                       | 1st Alert Domain   | 1st Alert Domain Investigator Group   | 1st Alert Domain Supervisor Group   | 2nd Alert Domain | 2nd Alert Domain Investigator Group | 2nd Alert Domain Supervisor Group | Output Path No Response                           |
      | BANKTRADE_UF_IN_2ALERTS_TESTDATA.xml | BTS.TO.SSS.REQUEST | SSS.TO.BTS.INITIAL | SSS.TO.BTS.FINAL   | testFiles/MxMessages/BANKTRADEUFINMessage.xml.out | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/BANKTRADEUFINMessage.xml.out |
      | SARIE_IN_SNB_2ALERTS_TESTDATA.xml    | BESS.IN            | BESS.OUT.1         | BESS.OUT.2         | testFiles/MxMessages/SARIEINMessage.xml.out       | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SSU              | SSU Investigator Group              | SSU Supervisor Group              | testFiles/MxMessages/SARIEINMessage.xml.out       |

  @SSSMP1VUIO-2270
  @ConsolidatedSanity
  Scenario Outline: PS Release+Release - A test to check if RT messages sent from file are properly processed to generate alerts
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |

    Examples:
      | XML SOAP File                |
      | PRESCREENING_2Alerts_RT2.xml |

  @SSSMP1VUIO-2270
  @ConsolidatedSanity
  Scenario Outline: PS Release+Release - Move First Alert To Release Status And Check No Second Response Is Sent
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
     #Execute Request Release action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "SSU Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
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
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | SSU    |

  @SSSMP1VUIO-2270
  @ConsolidatedSanity
  Scenario Outline: PS Release+Release - Move Second Alert To Released Status, Check Transaction Updated And Check Second Response Sent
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
     #Check Transaction status updated to Passed
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I should see "Passed" in the "Response" column
     #Check transaction deleted from Active Transactions
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I wait here for: "3" seconds
    And I assert that I can see any element with the following texts
      | No records found |
      #Check second response after alert is Released
    And I save all WLM TF responses on queue "PS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/2270secondResponse.xml.out"
    Then I read the checks from the response file and confirm DISAPPROVED for second <value> tags for unique message Id in file "testFiles/MxMessages/2270secondResponse.xml.out"
    Then I am logging out
    Examples:
      | users | Action  | Comment          | AuditFromStatus   | AuditToStatus | Reason | Domain |
      | admin | Release | Autotest Comment | Release Requested | Released      | Others | AML    |

  # =====================================================================================
  # CONSOLIDATED (merged from SSSMP1VUIO-1405): Release + Release on two alerts (Payment
  # Operations + SSU) from a single generated MQ message (SNB.TO.NETREVEAL). Distinct entry
  # mechanism (raw 2-alert generation), therefore kept as separate scenarios.
  # =====================================================================================
  @SSSMP1VUIO-1405
  @ConsolidatedSanity
  Scenario: 1405 Release+Release - Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1405_Generate2Alerts.xml"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/1405mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/1405mxMessage.xml.out"
    And I remember the transaction ID from the response file "testFiles/MxMessages/sanity/messages/1405mxMessage.xml.out"
    Then I clear the message queue "SNB.FROM.NETREVEAL.1"

  @SSSMP1VUIO-1405
  @ConsolidatedSanity
  Scenario Outline: 1405 Release+Release - Move First (Payment Operations) Alert To Released, No Second Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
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
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I confirm there is no second response on queue "SNB.FROM.NETREVEAL.1"
    Then I am logging out

    Examples:
      | users |
      | admin |

  @SSSMP1VUIO-1405
  @ConsolidatedSanity
  Scenario Outline: 1405 Release+Release - Move Second (SSU) Alert To Released And Capture Second Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "SSU" value
    And I select the first not locked Wlm Alert on the All Alerts Page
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
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    Then I save the response to file "testFiles/MxMessages/1405secondResponse2.xml.out"
    Then I am logging out

    Examples:
      | users |
      | admin |

