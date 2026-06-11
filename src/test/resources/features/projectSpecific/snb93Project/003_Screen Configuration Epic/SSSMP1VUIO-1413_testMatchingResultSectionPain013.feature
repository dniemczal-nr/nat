#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1413 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-1413
@SSSMP1VUIO-2366
@snb_apps_93_1.9.0
@snb_apps_93_2.04.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1413-Ensure Pain013 details alert in mathcing result section is mapped correctly / SSSMP1VUIO-2366 Add three MX fields to Alerts Search screen

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare test message
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-1414_Pain013MessageSearchCriteria.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I wait here for: "2" seconds
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                                                                                                              |
      | Active/Inactive                 | Active                                                                                                             |
      | Status                          | New                                                                                                                |
      | Alert ID                        | W%                                                                                                                 |
    And I filter results by "Realtime Message ID" column with "PAIN013_MAP_00112" value
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "Message Type" column with "CdtrPmtActvtnReq" value
    #SNB Attributes CHECK
    And I see value: "PAIN01311" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "CdtrPmtActvtnReq" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I do not see any value in column name: "Value Date" in section: "Matching Alerts"
    And I do not see any value in column name: "Amount" in section: "Matching Alerts"
    And I do not see any value in column name: "Currency" in section: "Matching Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "MSGID123456788" in column: "Transaction Message ID" in row: "1" in section name: "Matching Alerts"
    And I see value: "SSSMP1VUIO-2366-E2E" in column: "Transaction End to End ID" in row: "1" in section name: "Matching Alerts"
    And I see value: "PAIN01311" in column: "Transaction Instruction ID" in row: "1" in section name: "Matching Alerts"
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
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click element by id: "SNB_WLM_MyAlertsSearchtab"
    #Check search criteria fields
    And I maximise SEARCH MY ALERTS section
    #SNB Attributes CHECK
    And I enter value: "%W%" to text field with Id: "SNB_WLM_MyAlertsSearch__WLM_AlertsSearch_AlertID"
    And I click button with label: "Search"
    And I filter results by "Realtime Message ID" column with "PAIN013_MAP_00112" value
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I see value: "PAIN01311" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "CdtrPmtActvtnReq" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I do not see any value in column name: "Value Date" in section: "My Alerts"
    And I do not see any value in column name: "Amount" in section: "My Alerts"
    And I do not see any value in column name: "Currency" in section: "My Alerts"
    And I see value: "CREDITOR" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "DEBTORBI" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Debtor Name" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "DE21500105170123456789" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "AMLSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "CR89370400440532013000" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    Then I am logging out

    Examples:
      | users |
      | admin |

