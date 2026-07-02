#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1420 -Dheadless=false


@SSSMP1VUIO-1420

@snb_apps_93
@snb_apps_93_1.9.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1420 Receive a SWIFT Message then make a search first on All Alerts, then on My Alerts, confirm the content of the fields

  Background:
    Given I open NetReveal Environment
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1820_SWIFTMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

  Scenario Outline: SNB 1: Verify I can login and access to all alerts page, make a search and check the content of the section, assign an alert, then search for it on My Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | #13#2#3#4#1820             |
      | Transaction Reference 20        | SSSMP1VUIO-1820-20         |
      | Transaction Reference 21        | SSSMP1VUIO-1820-21         |
      | Value Date                      | 01/05/2009                 |
      | Message Direction               | I                          |
      | Amount Between                  | 10                         |
      | Currency                        | USD – United States Dollar |
      | Requester Account Number - IBAN | IR%                        |
      | Receiver Account Number - IBAN  | GB%                        |
      | Requester Name                  | Hamas                      |
      | Receiver Name                   | Robert Mugabe%             |

    And I filter results by "Realtime Message ID" column with "#13#2#3#4#1820" value
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
    Then I see value: "SSSMP1VUIO-1820-20" in column: "Ref 20" in row: "1" in section name: "Matching Alerts"
    And I see value: "SSSMP1VUIO-1820-21" in column: "Ref 21" in row: "1" in section name: "Matching Alerts"
    And I see value: "103" in column: "Message Type" in row: "1" in section name: "Matching Alerts"
    And I see value: "25/07/2025 GMT+0100" in column: "Value Date" in row: "1" in section name: "Matching Alerts"
    And I see value: "I" in column: "Direction" in row: "1" in section name: "Matching Alerts"
    And I see value: "1,234,567.52" in column: "Amount" in row: "1" in section name: "Matching Alerts"
    And I see value: "USD" in column: "Currency" in row: "1" in section name: "Matching Alerts"
    And I see value: "BNLIITR1" in column: "Receiver BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "AIBKIT20" in column: "Sender BIC" in row: "1" in section name: "Matching Alerts"
    And I see value: "Hamas" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "IR820540102680020817909002" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Robert Mugabe" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "GB82WEST12345698765432" in column: "Beneficiary Account Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I see any value in column name: "Created On" in section: "Matching Alerts"
    When I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    #Assigning an alert to be able to find it in My Active Alerts
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    Then I am logging out


    Examples:
      | users  |
      | admin  |

  Scenario Outline: SNB 2: I login and access to my alerts page, make a search and check the content of the section, assign an alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
And I am providing and submitting a search criteria on My Alerts:
      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | #13#2#3#4#1820             |
      | Transaction Reference 20        | SSSMP1VUIO-1820-20         |
      | Transaction Reference 21        | SSSMP1VUIO-1820-21         |
      | Value Date                      | 01/05/2009                 |
      | Message Direction               | I                          |
      | Amount Between                  | 10                         |
      | Currency                        | USD – United States Dollar |
      | Requester Account Number - IBAN | IR%                        |
      | Receiver Account Number - IBAN  | GB%                        |
      | Requester Name                  | Hamas                      |
      | Receiver Name                   | Robert Mugabe%             |
    Then I see value: "SSSMP1VUIO-1820-20" in column: "Ref 20" in row: "1" in section name: "My Alerts"
    And I see value: "SSSMP1VUIO-1820-21" in column: "Ref 21" in row: "1" in section name: "My Alerts"
    And I see value: "103" in column: "Message Type" in row: "1" in section name: "My Alerts"
    And I see value: "25/07/2025 GMT+0100" in column: "Value Date" in row: "1" in section name: "My Alerts"
    And I see value: "I" in column: "Direction" in row: "1" in section name: "My Alerts"
    And I see value: "1,234,567.52" in column: "Amount" in row: "1" in section name: "My Alerts"
    And I see value: "USD" in column: "Currency" in row: "1" in section name: "My Alerts"
    And I see value: "BNLIITR1" in column: "Receiver BIC" in row: "1" in section name: "My Alerts"
    And I see value: "AIBKIT20" in column: "Sender BIC" in row: "1" in section name: "My Alerts"
    And I see value: "Hamas" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "IR820540102680020817909002" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Robert Mugabe" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "GB82WEST12345698765432" in column: "Beneficiary Account Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    And I see any value in column name: "Created On" in section: "My Alerts"
    Then I wait here for: "1" seconds
    Then I am logging out


    Examples:
      | users  |
      | admin  |