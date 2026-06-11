#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1415 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1415
@snb_apps_93_1.7.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1415-Ensure Camt 029 details alert in mathcing result section is mapped correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1416_Camt029MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                                                                                                              |
      | Active/Inactive                 | Active                                                                                                             |
      | Status                          | New                                                                                                                |
      | Alert ID                        | W%                                                                                                                 |
    And I filter results by following criteria
      | column               | value              |
      | Realtime Message ID  | CAMT029_MAP_00109  |
      | Type/Sub-Type        | AML                |
      | Message Type         | CstmrPmtCxlReq     |
    #SNB Attributes CHECK
    And I do not see any value in column name: "Ref 20" in section: "Matching Alerts"
    And I see value: "CstmrPmtCxlReq" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I do not see any value in column name: "Value Date" in section: "Matching Alerts"
    And I do not see any value in column name: "Amount" in section: "Matching Alerts"
    And I do not see any value in column name: "Currency" in section: "Matching Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I do not see any value in column name: "Remitter Account Number" in section: "Matching Alerts"
    And I do not see any value in column name: "Beneficiary Account Number" in section: "Matching Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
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
    And I am providing and submitting a search criteria on My Alerts:
      | field       | value              |
      | Date From   | 01/05/2009         |
      | Alert ID    | %W%                |
    #Check search criteria fields
#SNB Attributes CHECK
    And I filter results by "Realtime Message ID" column with "CAMT029_MAP_00109" value
#    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I do not see any value in column name: "Ref 20" in section: "My Alerts"
    And I see value: "CstmrPmtCxlReq" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I do not see any value in column name: "Value Date" in section: "My Alerts"
    And I do not see any value in column name: "Amount" in section: "My Alerts"
    And I do not see any value in column name: "Currency" in section: "My Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I do not see any value in column name: "Remitter Account Number" in section: "My Alerts"
    And I do not see any value in column name: "Beneficiary Account Number" in section: "My Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    Then I am logging out

    Examples:
      | users |
      | admin |