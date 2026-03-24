#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1633 -Dheadless=false

#Based on SSSMP1VUIO-1409

@snb_apps_93
@SSSMP1VUIO-1633
@snb_apps_93_1.7.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1633-Test to ensure that the fields are autopoulated correctly

  Background:
    Given I open NetReveal Environment

  Scenario: Prepare SOAP message
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-1633_correctAutoPopulation_SOAP.xml |

  Scenario Outline: 1-SNB Auto Population Excluded Parameters SSU
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Active/Inactive          | Active       |
      | Status                   | New          |
      | Unique Message Reference | SSSMP1VUIO#SWIFTMT#PAYOPS#2298 |
      | Requester Account Number - IBAN| SSUBAcc666666666666666666666666666 |

    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO#SWIFTMT#PAYOPS#2298" value
    And I filter results by "Type/Sub-Type" column with "SSU" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #MAKING ASSIGN ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I see value: "SSUBAcc666666666666666666666666666" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "BNLIITR1" in column: "AGENT_BIC" in row: "1" in section name: "Enter Data"
    And I see value: "SSUBID77777777777777" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SP_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "SNB SSS Main" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"

    Examples:
      | users |
      | admin |

  Scenario Outline: 2-SNB Auto Population Excluded Parameters SNB Internal List
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Alert ID                 | W%           |
      | Active/Inactive          | Active       |
      | Status                   | New          |
      | Unique Message Reference | SSSMP1VUIO#SWIFTMT#PAYOPS#2298 |
      | Requester Account Number - IBAN| SSUBAcc666666666666666666666666666 |

    And I filter results by "Realtime Message ID" column with "SSSMP1VUIO#SWIFTMT#PAYOPS#2298" value
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #MAKING ASSIGN ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I see value: "SSUBAcc666666666666666666666666666" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "BNLIITR1" in column: "AGENT_BIC" in row: "1" in section name: "Enter Data"
    And I see value: "SNBIID44444444444444" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SP_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "SNB SSS Main" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"

    Examples:
      | users |
      | admin |