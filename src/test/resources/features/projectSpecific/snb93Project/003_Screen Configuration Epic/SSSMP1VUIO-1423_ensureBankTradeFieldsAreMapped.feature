#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1422 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1423
@snb_apps_93_2.4.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-1423-Ensure BankTrade fields are mapped correctly in matching alert section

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
        And I filter results by "Realtime Message ID" column with "BANKTRADE#AML" value
        And I filter results by "Type/Sub-Type" column with "BankTrade" value
    #SNB Attributes CHECK
    #SNB Attributes in Matching Alerts section CHECK
        And I see value: "10,000,666" in column: "Amount" in row: "1" in section name: "Matching Alerts"
        And I see value: "USD" in column: "CURRENCY" in row: "1" in section name: "Matching Alerts"
        And I see value: "AMLMSWIFTCustWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW" in column: "Remitter Name" in row: "1" in section name: "Matching Alerts"
        And I see value: "BankTrade" in column: "Data source" in row: "1" in section name: "Matching Alerts"
        And I see value: "AmlSrAcc55555555555555555555555555" in column: "Remitter Account Number" in row: "1" in section name: "Matching Alerts"
        And I see value: "AmlSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "Matching Alerts"
        And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "Matching Alerts"
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
        And I select key action type: "Assign"
        And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Workflow completion success message is visible on Alert Details Page

        Examples:
            | users | XML SOAP File                                             |
            | admin | 1423_SOAP_BANKTRADE.xml |

    Scenario Outline: 2-SNB Attributes test on My Work My Active Alerts
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "My Work->My Alerts->My Active Alerts"
    #Check search criteria fields
    #SNB Attributes CHECK
        And I am providing and submitting a search criteria on My Alerts:
            | Message ID               | remembered         |
            | Alert ID                 | W%                 |
        And I filter results by "Realtime Message ID" column with "BANKTRADE#AML" value
        And I see value: "10,000,666" in column: "Amount" in row: "1" in section name: "My Alerts"
        And I see value: "USD" in column: "CURRENCY" in row: "1" in section name: "My Alerts"
        And I see value: "AMLMSWIFTCustWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW" in column: "Remitter Name" in row: "1" in section name: "My Alerts"
        And I see value: "BankTrade" in column: "Data source" in row: "1" in section name: "My Alerts"
        And I see value: "AmlSrAcc55555555555555555555555555" in column: "Remitter Account Number" in row: "1" in section name: "My Alerts"
        And I see value: "AmlSrCustNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN" in column: "Beneficiary Name" in row: "1" in section name: "My Alerts"
        And I see value: "Open" in column: "Transaction Status" in row: "1" in section name: "My Alerts"
        Then I am logging out

        Examples:
            | users |
            | admin |