#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1422 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1422
@snb_apps_93_1.7.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1422-Ensure PreScreening fields are mapped correctly in matching alert section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1-SNB Attributes test on Group Work All Alerts
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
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
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111" value
    And I filter results by "Type/Sub-Type" column with "PreScreening" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
    And I see value: "receiverIdNumber_DATest" in column: "Receiver Id" in row: "1" in section name: "Matching Alerts"
    And I see value: "DATstBchNm" in column: "Branch Number" in row: "1" in section name: "Matching Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
    And I see value: "receivername_DATest" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "requesterName_DATest" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
    And I see value: "PreScreening" in column: "Data source" in row: "1" in section name: "Matching Alerts"
    And I see value: "requesterIdNumber_AKACustomerID_DATest" in column: "Customer Id" in row: "1" in section name: "Matching Alerts"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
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
    And I filter results by "Realtime Message ID" column with "PACS004_MAP_00111" value
    And I see value: "receiverIdNumber_DATest" in column: "Receiver Id" in row: "1" in section name: "My Alerts"
    And I see value: "DATstBchNm" in column: "Branch Number" in row: "1" in section name: "My Alerts"
    And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
    And I see value: "receivername_DATest" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
    And I see value: "requesterName_DATest" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
    And I see value: "PreScreening" in column: "Data source" in row: "1" in section name: "My Alerts"

    Examples:
      | users |
      | admin |