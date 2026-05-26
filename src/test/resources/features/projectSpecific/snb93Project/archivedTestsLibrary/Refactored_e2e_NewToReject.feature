#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1331 -Dheadless=false



@SSSMP1VUIO-NewToRejecteddd

Feature: New To Reject Workflow Action TC

    Background:
        Given I open NetReveal Environment

    #SCENARIO 1
    @Repeat:1000
    Scenario Outline:  SNB 1: Workflow for AML/SSU/Compliance/PreScreening (New > Under Investigation > Reject Requested > Rejected)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value          |
            | Active/Inactive | Active         |
            | Status          | New            |
            | Date From       | 01/05/2009     |
            | Message ID      | remembered     |
            | Data Source     | <dataSource>   |
            | Type/Sub-Type   | <Alert Domain> |
        And I select the first not locked Wlm Alert on the All Alerts Page
   #Assigning the alert New -> Under Investigation
        And I select key action type: "Assign"
        Then I see following values in dropdown field
            | VALUE                             | DROPDOWN FIELD NAME |
            | <Alert Domain Investigator Group> | GROUP_ID            |
        When I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
   #Execute Request Reject
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System User%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
   #Execute Reject
        And I select key action type: "Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I click button with label: "Confirm"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        Then I am logging out

        Examples:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
#            | AML                | AML Investigator Group                | AML Supervisor Group                | QuickPay     |
#            | AML                | AML Investigator Group                | AML Supervisor Group                | MoneyGram    |
#            | AML                | AML Investigator Group                | AML Supervisor Group                | SARIE        |
#            | SSU                | SSU Investigator Group                | SSU Supervisor Group                | QuickPay     |
#            | SSU                | SSU Investigator Group                | SSU Supervisor Group                | MoneyGram    |
#            | SSU                | SSU Investigator Group                | SSU Supervisor Group                | BankTrade    |
#            | Compliance         | Compliance Investigator Group         | Compliance Supervisor Group         | QuickPay     |
#            | Compliance         | Compliance Investigator Group         | Compliance Supervisor Group         | MoneyGram    |
#            | Compliance         | Compliance Investigator Group         | Compliance Supervisor Group         | MoneyGram    |

#            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | MoneyGram    |
#            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SARIE        |
#            | AML                | AML Investigator Group                | AML Supervisor Group                | PreScreening |
#            | PreScreening       | PreScreening Investigator Group       | PreScreening Supervisor Group       | PreScreening |
#            | Compliance         | Compliance Investigator Group         | Compliance Supervisor Group         | BankTrade    |
#            | AML                | AML Investigator Group                | AML Supervisor Group                | BankTrade    |

