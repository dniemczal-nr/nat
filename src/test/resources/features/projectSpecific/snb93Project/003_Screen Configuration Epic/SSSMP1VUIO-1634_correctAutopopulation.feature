#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1633 -Dheadless=false

@snb_apps_93
@SSSMP1VUIO-1634
#@snb_apps_93_2.03.0
#@snb_apps_93_003

Feature: SSSMP1VUIO-1634-Test to ensure that the fields are autopoulated correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare MQ message
    When I prepare an unique WLM TF messages from SVN file "SSSMP1VUIO-1634_TestData.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

  Scenario Outline: 1-SNB Auto Population Excluded Parameters - for MoneyGram - AML Monitoring List
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
    And I filter results by "Realtime Message ID" column with "<MessageID>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #MAKING EXCLUDE ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    #CHECKING THE FIELD CONTENT
    And I see value: "" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "QPMG" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "<RecipientFullName>" in column: "NAME" in row: "1" in section name: "Enter Data"
    And I see value: "AMLQCustCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SENDER_IBAN" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
    And I see value: "Asia Pacific" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "<SenderID>" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"
    Then I am logging out

    Examples:
      | MessageID                 | RecipientFullName                                                                      | SenderID  |
      | 1634_MG_AML_EMPTY_EMPTY   |                                                                                        |           |
      | 1634_MG_AML_REC_FULL_NAME | AMLQCustCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC |           |
      | 1634_MG_AML_SENDER_ID     |                                                                                        | PO2487394 |
      | 1634_MG_AML_BOTH_BOTH     | AMLQCustCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC | PO2487394 |


  Scenario Outline: 2-SNB Auto Population Excluded Parameters - for MoneyGram - Worldcheck List
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
    And I filter results by "Realtime Message ID" column with "<MessageID>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #MAKING EXCLUDE ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    #CHECKING THE FIELD CONTENT
    And I see value: "" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "7808081" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "<RecipientFullName>" in column: "SP_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SENDER_IBAN" in row: "1" in section name: "Enter Data"
    And I see value: "Asia Pacific" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "WCQPMG1CustKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
    And I see value: "<SenderID>" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"
    Then I am logging out

    Examples:
      | MessageID                 | RecipientFullName                                                                      | SenderID  |
      | 1634_MG_WC_EMPTY_EMPTY    |                                                                                        |           |
      | 1634_MG_WC_REC_FULL_NAME  | WCQPMG1CustKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK |           |
      | 1634_MG_WC_SENDER_ID      |                                                                                        | PO2487394 |
      | 1634_MG_WC_BOTH_BOTH      | WCQPMG1CustKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK | PO2487394 |