@all
#@wlm
@P2
@WLM_WlmTransactionFilteringMisAlertsChangeDashboard

Feature: [WLM][P2][DNBPLATMIG-5586] Change DASHBOARD - WLM Transaction Filtering MIS Alerts

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Scenarios included after first Sanity Checks

    # Prerequirements

  @DNBPLATMIG-5586_1_Prerequirements
  Scenario Outline: Sending messages
    When I send "20" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | messageName                |
      | DNBPLATMIG-5586_Alert1.xml |
      | DNBPLATMIG-5586_Alert2.xml |

  @DNBPLATMIG-5586_1_Prerequirements
  Scenario Outline: Performing key action: <dropdownValue>
    When I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<messageID>" to text field: "AT_MESSAGE_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<typeSubtype>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<initialStatus>" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "<dropdownValue>" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I logout from application

    Examples:
      | typeSubtype                  | messageID | initialStatus    | dropdownValue  |
      | WLM - Filtering Transactions | Real test | New              | Request Reject |
      | WLM - Filtering Transactions | Real test | New              | Release        |
      | WLM - Filtering Transactions | Real test | New              | Request Block  |
      | WLM - Filtering Transactions | Real test | Request Rejected | Reject         |

  @DNBPLATMIG-5586_1_Prerequirements
  Scenario Outline: Performing key action: Block
    When I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<messageID>" to text field: "AT_MESSAGE_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<typeSubtype>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Block Requested" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | messageID | typeSubtype                  |
      | Real test | WLM - Filtering Transactions |

  @DNBPLATMIG-5586_1_Prerequirements
  Scenario Outline: Performing key action: <dropdownValue>
    When I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<messageID>" to text field: "AT_MESSAGE_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<typeSubtype>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "Assign" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I enter value: "<assignedToUser>" to text field: "USER_NAME"
    # Btn Search
    And I click element by id: "Search_spanicon"
    And I click on link in row: "1" in field "AlertUserNameResults" in section name: "Matching Users"
    And I logout from application

    Examples:
      | messageID | typeSubtype                  | assignedToUser        |
      | Real test | WLM - Filtering Transactions | %dnb_wlm_investigator |

  @DNBPLATMIG-5586_1_Prerequirements
  Scenario Outline: Validating if there are alerts with status - <status>
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<typeSubtype>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I enter value: "<status>" to filter field: "Status"
    Then I see value: "<typeSubtype>" in field: " DOMAIN_CODE" in the table
    And I logout from application

    Examples:
      | status   | typeSubtype                  |
      | Blocked  | WLM - Filtering Transactions |
      | Released | WLM - Filtering Transactions |
      | Rejected | WLM - Filtering Transactions |

    # Test - MIS Alerts Report: WLM - Transaction Filtering Page

    # Dates range is validated under the ticket DNBPLATMIG-1282

  @DNBPLATMIG-5586_1
  Scenario: Validating default dates
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I select value: "TO_CHAR(CURRENT_DATE-1, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    And I select value: "TO_CHAR(CURRENT_DATE, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    Then I see value: "[TO_CHAR(CURRENT_DATE-1, 'DD/MM/YYYY')]" in text field: "WW_CREATION_TIMESTAMP_FROM"
    And I see value: "[TO_CHAR(CURRENT_DATE, 'DD/MM/YYYY')]" in text field: "WW_CREATION_TIMESTAMP_TO"
    And I logout from application

    # Dates range is validated under the ticket DNBPLATMIG-1282

  @DNBPLATMIG-5586_1
  Scenario Outline: Validating field: <field>
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I enter value: "<value>" to text field: "<textField>"
    And I click button with label: "Submit"
    Then I do not see warning containing message: "Error"
    But I see following columns in section
      | COLUMN NAME           | SECTION NAME          |
      | Alert Identifier      | MIS Report: TF Alerts |
      | Status                | MIS Report: TF Alerts |
      | Cut off time          | MIS Report: TF Alerts |
      | Assigned To           | MIS Report: TF Alerts |
      | Org Unit              | MIS Report: TF Alerts |
      | Data source           | MIS Report: TF Alerts |
      | Message Type          | MIS Report: TF Alerts |
      | Detection Check       | MIS Report: TF Alerts |
      | Alerted Watchlist     | MIS Report: TF Alerts |
      | Datasource field name | MIS Report: TF Alerts |
      | Match data            | MIS Report: TF Alerts |
      | Score                 | MIS Report: TF Alerts |
    And I logout from application

    Examples:
      | field           | value       | textField               |
      | Match Data      | %bin laden% | MATCH_DATA              |
      | Watchlist Entry | 3969        | REASON_RAISED_ON_REF_ID |

  @DNBPLATMIG-5586_1
  Scenario Outline: Validation of chart: <chart>
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    Then I see value: "<chart>" in field: "title"
    And I logout from application

    Examples:
      | chart         |
      | Cut-off times |
      | Direction     |
      | Othercountry  |
      | Currency      |

  @DNBPLATMIG-5586_1
  Scenario: Validation of chart Assigned To and inactive statuses
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I click on the bar with label: "Inactive" on the chart with the title: "Assigned to"
    Then I see value: "Inactive" in field: "filter"
    And I see element with name: "Released" on the pie chart with title: "Status" on Dashboard Page
    And I see element with name: "Blocked" on the pie chart with title: "Status" on Dashboard Page
    And I see element with name: "Rejected" on the pie chart with title: "Status" on Dashboard Page
    And I logout from application

    # TODO Method for validating filtering alerts when > 1 value is selected. For the example above - validating if
    # only statuses: Released, Blocked and Rejected are visible in the table

  @DNBPLATMIG-5586_1
  Scenario Outline: Verifying assiging on Dashboard Page
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I click on the bar with label: "<assignedToUser>" on the chart with the title: "Assigned to"
    Then I see value: "<assignedToUser>" in field: "filter"
    And I logout from application

    Examples:
      | assignedToUser       |
      | DNB WLM Investigator |

     # Scenarios included after second Sanity Checks

  @DNBPLATMIG-5586_2_Prerequirements
  Scenario Outline: Sending messages
    When I send "5" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | messageName                                    |
      | DNBPLATMIG-5586_Timestamp1999-12-30000002.xml  |
      | DNBPLATMIG-5586_Timestamp2010-01-011632101.xml |
      | DNBPLATMIG-5586_Timestamp2011-05-061531105.xml |
      | DNBPLATMIG-5586_Timestamp2024-01-19120103.xml  |

  @DNBPLATMIG-5586_2
  Scenario Outline: Verifying Cut-off times filtering
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Transaction Filtering MIS Alerts" to call screen
    And I click on the bar with label: "<label>" on the chart with the title: "Cut-off times"
    Then I see value: "<label>" in field: "filter"
    And I logout from application

    Examples:
      | label            |
      | 06-05-2011 15:31 |
      | 19-01-2024 12:01 |
      | 30-12-1999 00:00 |
      | 01-01-2010 16:00 |