#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1422 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1422
@snb_apps_93_1.7.0
@snb_apps_93_003
@rt2

Feature: SSSMP1VUIO-1422-Ensure PreScreening fields are mapped correctly in matching alert section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                              |
      | Alert ID                        | W%                                 |
      | Active/Inactive                 | Active                             |
      | Status                          | New                                |
      | Message ID                      | remembered                         |
    And I filter results by "Realtime Message ID" column with "PreScreening1422MatchingAlertSection" value
    And I filter results by "Type/Sub-Type" column with "Fraud" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "receiverIdNumber_DATest" in column: "Receiver Id" in row: "1" in section name: "Matching Alerts"
    And I see value: "DATstBchNm" in column: "Branch Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I see value: "receivername_DATest" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "requesterName_DATest" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "PreScreening" in column: "Data source" in row: "1" in section name: "Matching Alerts"
    And I add the "Customer Id" column to the result section on all alerts
    And I see value: "requesterIdNumber_AKACustomerID_DATest" in column: "Customer Id" in row: "1" in section name: "Matching Alerts"
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users | XML SOAP File                                             |
      | admin | SSSMP1VUIO-1422_PreScreeningMessageMatchingAlert_SOAP.xml |

  Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    #Check search criteria fields
    #SNB Attributes CHECK
    And I am providing and submitting a search criteria on My Alerts:
      | Message ID               | remembered         |
      | Alert ID                 | W%                 |
    And I filter results by "Realtime Message ID" column with "PreScreening1422MatchingAlertSection" value
    And I see value: "receiverIdNumber_DATest" in column: "Receiver Id" in row: "1" in section name: "My Alerts"
    And I see value: "DATstBchNm" in column: "Branch Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    And I see value: "receivername_DATest" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "requesterName_DATest" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "PreScreening" in column: "Data source" in row: "1" in section name: "My Alerts"
    Then I am logging out

    Examples:
      | users |
      | admin |