#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-764 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1418
@snb_apps_93_2.06.0
@snb_apps_93_003
@myalertsanity


Feature: SSSMP1VUIO-1418-Ensure search criteria are added and mapped correctly for PreScreening Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field            | value                                  |
      | Alert ID         | W%                                     |
      | Active/Inactive  | Active                                 |
      | Status           | New                                    |
      | Message ID       | remembered                             |
      | Customer ID      | requesterIdNumber_AKACustomerID_DMTest |
      | Receiver ID      | receiverIdNumber_DMTest                |
      | Requester Name   | requesterName_DMTest                   |
      | Receiver Name    | receivername_DMTest                    |
      | Transaction Code | AR0001                                 |
      | Transaction Type | CHEQUE-ISSUANCE-NS                     |
    And I filter results by "Realtime Message ID" column with "PreScreening1418SearchAlertSection" value
    And I see value: "receiverIdNumber_DMTest" in column: "Receiver Id" in row: "1" in section name: "Matching Alerts"
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users | XML SOAP File                                           |
      | admin | SSSMP1VUIO-1418_PreScreeningMessageSearchAlert_SOAP.xml |



  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am providing and submitting a search criteria on My Alerts:
      | Alert ID         | W%                                     |
      | Message ID       | remembered                             |
      | Customer ID      | requesterIdNumber_AKACustomerID_DMTest |
      | Receiver ID      | receiverIdNumber_DMTest                |
      | Requester Name   | requesterName_DMTest                   |
      | Receiver Name    | receivername_DMTest                    |
      | Transaction Code | AR0001                                 |
      | Transaction Type | CHEQUE-ISSUANCE-NS                     |
    And I filter results by "Realtime Message ID" column with "PreScreening1418SearchAlertSection" value
    And I see value: "receiverIdNumber_DMTest" in column: "Receiver Id" in row: "1" in section name: "My Alerts"
    Then I am logging out

    Examples:
      | users |
      | admin |






