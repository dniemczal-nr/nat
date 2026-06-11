#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1409 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1409
@snb_apps_93_1.7.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1409-Ensure Pacs004 fields are mapped correctly in matching alert section

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1410_Pacs004MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Transaction Reference 20 | PACS00400111 |
      | Active/Inactive          | Active       |
      | Status                   | New          |
      | Alert ID                 | W%           |
      | Unique Message Reference | PACS004_MAP_00111 |
      | Requester Account Number - IBAN| DEBTOR-ACCOUNT-001 |
      | Requester Name           | Debtor Bank Name |
      | Receiver Name            | Creditor Bank Name |
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111" value
    And I filter results by "Type/Sub-Type" column with "AML" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "PACS00400111" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "FIToFIPmtRtr" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Value Date" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Amount" in row: "1" in section name: "Matching Alerts"
    And I see value: "" in column: "Currency" in row: "1" in section name: "Matching Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Bank Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTOR-ACCOUNT-001" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Creditor Bank Name" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "CREDITOR-ACCOUNT-001" in column: "Beneficiary Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I see value: "PACS004_MAP_00111" in column: "Realtime Message ID" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTOR-ACCOUNT-001" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Bank Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "Creditor Bank Name" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    #Check search criteria fields
#SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | Transaction Reference 20 | PACS00400111       |
      | Requester Name           | Debtor Bank Name   |
      | Receiver Name            | Creditor Bank Name |
      | Sender BIC               | DEBTBICX           |
      | Receiver BIC             | CREDTICX           |
      | ALert ID                 | W%                 |
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111" value
    And I see value: "PACS00400111" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "FIToFIPmtRtr" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Value Date" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Amount" in row: "1" in section name: "My Alerts"
    And I see value: "" in column: "Currency" in row: "1" in section name: "My Alerts"
    And I see value: "CREDTICX" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTBICX" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Debtor Bank Name" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTOR-ACCOUNT-001" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Creditor Bank Name" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "CREDITOR-ACCOUNT-001" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"
    Then I am logging out

    Examples:
      | users |
      | admin |