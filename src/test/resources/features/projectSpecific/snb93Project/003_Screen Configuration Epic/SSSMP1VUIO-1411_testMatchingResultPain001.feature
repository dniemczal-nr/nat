#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1411 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1411
@snb_apps_93_1.7.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1411-Ensure Pain 001 matching result are added and mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-1411_Pain001MessageSearchCriteria.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I wait here for: "2" seconds
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PAIN00100109 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
    And I filter results by "Realtime Message ID" column with "PAIN001_MAP_00109" value
    And I filter results by "Status" column with "New" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "PAIN00100109" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "CstmrCdtTrfInitn" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Value Date" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Amount" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Currency" in row: "1" in section name: "Matching Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "CR89370400440532013000" in column: "Beneficiary Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click element by id: "SNB_WLM_MyAlertsSearchtab"
    #Check search criteria fields
    And I maximise SEARCH MY ALERTS section
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                                                                                                |
      | Transaction Reference 20        | PACS00800109                                                                                         |
      | Alert ID                        | W%
    And I filter results by "Realtime Message ID" column with "PAIN001_MAP_00109" value
    And I see value: "PAIN00100109" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "CstmrCdtTrfInitn" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Value Date" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Amount" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Currency" in row: "1" in section name: "My Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "CR89370400440532013000" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"

    Examples:
      | users |
      | admin |