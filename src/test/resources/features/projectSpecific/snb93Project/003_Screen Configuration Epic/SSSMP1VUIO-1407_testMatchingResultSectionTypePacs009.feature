#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1407 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1407
@snb_apps_93_1.7.0
@snb_apps_93_003
@sanity_check

Feature: SSSMP1VUIO-1407-Ensure Pacs009 details in matching result section is mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1408_Pacs009MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes in Matching Alerts test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I wait here for: "2" seconds
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00900108 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
      | Date From                | 02/10/2020   |
#    And I enter value: "PACS00900108" to text field: "SNB_TXN_REF_20"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I reset result view on All Alerts Page
    And I filter results by "Realtime Message ID" column with "PACS009_MAP_00108" value
#    And I filter results by "Status" column with "New" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "PACS00900108" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "FICdtTrf" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I see value: "25/10/2023 GMT+0100" in column: "Value Date" in row: "1" in section name: "Matching Alerts"
    And I see value: "1,000" in column: "Amount" in row: "1" in section name: "Matching Alerts"
    And I see value: "EUR" in column: "Currency" in row: "1" in section name: "Matching Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Bank Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "DE89370400440532013000" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Creditor Bank Name" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "GB29NWBK60161331926819" in column: "Beneficiary Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes in Matching Alerts test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click element by id: "SNB_WLM_MyAlertsSearchtab"
    #Check search criteria fields
    And I maximise SEARCH MY ALERTS section
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | Transaction Reference 20 | PACS00900108           |
      | Value Date               | 25/10/2023             |
      | Amount Between           | 1000                   |
      | Requester Account - IBAN | DE89370400440532013000 |
      | Receiver Account - IBAN  | GB29NWBK60161331926819 |
      | Requester Name           | Debtor Bank Name       |
      | Receiver Name            | Creditor Bank Name     |
      | Sender BIC               | DEBTBICX               |
      | Receiver BIC             | CREDTICX               |
      | Alert ID                 | W%                     |
      | Currency                 | EUR – Euro Currency    |

#    And I enter value: "PACS00900108" to text field: "SNB_TXN_REF_20"
#    And I enter value: "25/10/2023" to text field: "SNB_VALUE_DATE_FROM"
#    And I enter value: "1000" to text field with Id: "SNB_WLM_MyAlertsSearch__SNB_WLM_Txn_Amount__FROM"
#    And I select value: "EUR – Euro Currency" from dropdown list with name: "AT_TXN_CURRENCY"
#    And I enter value: "DE89370400440532013000" to text field: "SNB_REQUESTER_ACCOUNT"
#    And I enter value: "GB29NWBK60161331926819" to text field: "SNB_RECEIVER_ACCOUNT"
#    And I enter value: "Debtor Bank Name" to text field: "SNB_REQUESTER_NAME"
#    And I enter value: "Creditor Bank Name" to text field: "SNB_RECEIVER_NAME"
#    And I enter value: "DEBTBICX" to text field: "AT_TXN_SENDER_BIC"
#    And I enter value: "CREDTICX" to text field: "AT_TXN_RECEIVER_BIC"
#    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PACS009_MAP_00108" value
#    And I reset result view on All Alerts Page
    And I see value: "PACS00900108" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "FICdtTrf" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I see value: "25/10/2023 GMT+0100" in column: "Value Date" in row: "1" in section name: "My Alerts"
    And I see value: "1,000" in column: "Amount" in row: "1" in section name: "My Alerts"
    And I see value: "EUR" in column: "Currency" in row: "1" in section name: "My Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Debtor Bank Name" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "DE89370400440532013000" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Creditor Bank Name" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "GB29NWBK60161331926819" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "2" seconds
    Then I am logging out

    Examples:
      | users |
      | admin |
