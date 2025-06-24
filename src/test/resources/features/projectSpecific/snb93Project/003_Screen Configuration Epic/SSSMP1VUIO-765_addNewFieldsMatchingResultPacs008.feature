#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-765 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-765
@snb_apps_93_1.7.0
@snb_apps_93_003

Feature: SSSMP1VUIO-765-Ensure Pacs008 matching result fields are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-765_Pacs008MessageMatchingResult.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

  Scenario Outline: 1-SNB Attributes in Matching Alerts test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00800109 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I wait here for: "2" seconds
#    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_00109" value
#    And I filter results by "Status" column with "New" value
    And I filter results by "Type/Sub-Type" column with "AML" value
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "PACS00800109" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "FIToFICstmrCdtTrf" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I see value: "02/10/2023 GMT+0100" in column: "Value Date" in row: "1" in section name: "Matching Alerts"
    And I see value: "1,000" in column: "Amount" in row: "1" in section name: "Matching Alerts"
    And I see value: "EUR" in column: "Currency" in row: "1" in section name: "Matching Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Creditor Name" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "CR89370400440532013000" in column: "Beneficiary Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes in Matching Alerts test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I click element by id: "SNB_WLM_MyAlertsSearchtab"
    #Check search criteria fields
    And I maximise SEARCH MY ALERTS section
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                                                                                                |
      | Transaction Reference 20        | PACS00800109                                                                                         |
      | Active/Inactive                 | Active                                                                                               |
      | Status                          | New                                                                                                  |
      | Date From                       | 02/10/2023                                                                                           |
      | Amount Between                  | 1000                                                                                                 |
      | Requester Account Number - IBAN | DE21500105170123456789                                                                               |
      | Receiver Account Number - IBAN  | CR89370400440532013000                                                                               |
      | Requester Name                  | AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN |
      | Receiver Name                   | Creditor Name                                                                                        |
      | Sender BIC                      | DEBTBICX                                                                                             |
      | Receiver BIC                    | CREDTICX                                                                                             |
      | Sender BIC                      | EFGHUS44                                                                                             |
      | Alert ID                        | W%                                                                                                   |
      | Currency                        | EUR – Euro Currency                                                                                  |
#    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
#    And I enter value: "02/10/2023" to text field: "SNB_VALUE_DATE_FROM"
#    And I enter value: "1000" to text field with Id: "SNB_WLM_MyAlertsSearch__SNB_WLM_Txn_Amount__FROM"
#    And I select value: "EUR – Euro Currency" from dropdown list with name: "AT_TXN_CURRENCY"
#    And I enter value: "DE21500105170123456789" to text field: "SNB_REQUESTER_ACCOUNT"
#    And I enter value: "CR89370400440532013000" to text field: "SNB_RECEIVER_ACCOUNT"
#    And I enter value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" to text field: "SNB_REQUESTER_NAME"
#    And I enter value: "Creditor Name" to text field: "SNB_RECEIVER_NAME"
#    And I enter value: "DEBTORBI" to text field: "AT_TXN_SENDER_BIC"
#    And I enter value: "CREDITOR" to text field: "AT_TXN_RECEIVER_BIC"
#    And I enter value: "EFGHUS44" to text field: "SNB_THIRD_PARTY_BIC"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_00109" value
#    And I reset result view on All Alerts Page
    And I see value: "PACS00800109" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "FIToFICstmrCdtTrf" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I see value: "02/10/2023 GMT+0100" in column: "Value Date" in row: "1" in section name: "My Alerts"
    And I see value: "1,000" in column: "Amount" in row: "1" in section name: "My Alerts"
    And I see value: "EUR" in column: "Currency" in row: "1" in section name: "My Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Creditor Name" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "CR89370400440532013000" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"

    Examples:
      | users |
      | admin |


  Scenario: Prepare test message for one alert
    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-765_Pacs008MessageMatchingResult_1alert.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"


  Scenario Outline: 3-Test transaction status on All alerts matching screen - Failed/Rejected status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00800109 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
#    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_1_00109" value
#    And I filter results by "Status" column with "New" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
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
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    #Ensure transaction status is updated to Failed this transaction
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I wait here for: "2" seconds
    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_1_00109" value
    And I filter results by "Status" column with "Rejected" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I see value: "Failed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"

    Examples:
      | users |
      | admin |

  Scenario: Prepare test message for one alert - Release
    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-765_Pacs008MessageMatchingResult_1alert.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"


  Scenario Outline: 4-Test transaction status on All alerts matching screen - Passed/Released status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00800109 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I wait here for: "2" seconds
#    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_1_00109" value
#    And I filter results by "Status" column with "New" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING Request Reject ON ALERT
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
     #Execute Reject action
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    #Ensure transaction status is updated to Failed this transaction
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00800109 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
#    And I wait here for: "2" seconds
#    And I enter value: "PACS00800109" to text field: "SNB_TXN_REF_20"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS008_MAPRESULT_1_00109" value
    And I filter results by "Status" column with "Released" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I see value: "Passed" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"

    Examples:
      | users |
      | admin |