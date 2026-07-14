#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2098 -Dheadless=false

@snb_apps_93
@snb_apps_93_003
@SSSMP1VUIO-2098
@snb_apps_93_2.05.0
@2098-test-evidence

Feature: SSSMP1VUIO-2098-Transaction Secondary Status screen check

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test functionality of screen SNB_WLM_TransactionSecondaryStatus
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I clear the message queue "<2nd Response Queue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
    And I click link with title: "No. of Alerts"
    And I see page with title: "Associated Alerts"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
    And I click button with label: "SNB_WLM_TransactionSecondaryStatus_ListSNB_WLM_TransactionSecondaryStatus_ExportToExcel0"
    And I wait for end of the processing
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Completed/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Completed" value
    And I filter results by "Transaction Secondary Status for Compliance and Payment Ops Domains" column with "Compliance Pending/Payment Ops Pending" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Rejected Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Released Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Authorization Pending Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Under Investigation Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "New Alert(s)" value
    And I filter results by "Transaction Secondary Status for Other Domains" column with "Information Pending Alert(s)" value
    And I am logging out

    Examples:
      | XML SOAP File                      | 2nd Response Queue |
      | SWIFT_IN_2ALERTS_TESTDATA_SOAP.xml | BESS.OUT.2         |


  Scenario Outline: BankTrade messages with 4 alert of Compliance, Payment Operations, AML and SSU

    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Type/Sub-Type   | Inward LG  |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Message ID      | remembered |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "New Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value           |
      | Date From                | 01/05/2009      |
      | Type/Sub-Type            | Inward LG       |
      | Active/Inactive          | Active          |
      | Status                   | New             |
      | Unique Message Reference | BANKTRADE#2098 |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "Inward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Inward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Under Investigation Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | Inward LG           |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | BANKTRADE#2098     |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Inward LG Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Authorization Pending Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                |
      | Date From                | 01/05/2009           |
      | Type/Sub-Type            | Inward LG            |
      | Active/Inactive          | Active               |
      | Status                   | Escalation Requested |
      | Unique Message Reference | BANKTRADE#2098       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "New Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Completed" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                   |
      | Date From                | 01/05/2009              |
      | Type/Sub-Type            | Compliance               |
      | Active/Inactive          | Active                  |
      | Status                   | Compliance Confirmation |
      | Unique Message Reference | BANKTRADE#2098         |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Compliance Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "New Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Completed" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value            |
      | Date From                | 01/05/2009       |
      | Type/Sub-Type            | Compliance        |
      | Active/Inactive          | Active           |
      | Status                   | Reject Requested |
      | Unique Message Reference | BANKTRADE#2098  |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "New Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Completed/Payment Ops Completed" on Transaction Secondary Status Page

    And I logout

    Examples:
      | XML SOAP File           |
      | 2098_SOAP_BANKTRADE.xml |

  Scenario Outline: QuickPay messages with 4 alert of Compliance, Payment Operations, AML and SSU

    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Message ID      | remembered |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "New Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I click on checkbox with name: "Select All"
    And I click button with label: "Delete Lock"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Type/Sub-Type            | AML           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      | Unique Message Reference | 2098#QUICKPAY |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Under Investigation Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | AML                 |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | 2098#QUICKPAY       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Awaiting Information Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                 |
      | Date From                | 01/05/2009            |
      | Type/Sub-Type            | AML                   |
      | Active/Inactive          | Active                |
      | Status                   | Information Requested |
      | Unique Message Reference | 2098#QUICKPAY         |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Under Investigation Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Type/Sub-Type            | AML           |
      | Active/Inactive          | Active        |
      | Status                   | No Response   |
      | Unique Message Reference | 2098#QUICKPAY |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Authorization Pending Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value             |
      | Date From                | 01/05/2009        |
      | Type/Sub-Type            | AML               |
      | Active/Inactive          | Active            |
      | Status                   | Release Requested |
      | Unique Message Reference | 2098#QUICKPAY     |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Under Investigation Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | AML                 |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | 2098#QUICKPAY       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Authorization Pending Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value            |
      | Date From                | 01/05/2009       |
      | Type/Sub-Type            | AML              |
      | Active/Inactive          | Active           |
      | Status                   | Reject Requested |
      | Unique Message Reference | 2098#QUICKPAY    |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page

    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Type/Sub-Type            | SSU           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      | Unique Message Reference | 2098#QUICKPAY |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Type/Sub-Type            | SSU           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      | Unique Message Reference | 2098#QUICKPAY |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "SSU Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | SSU                 |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | 2098#QUICKPAY       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                 |
      | Date From                | 01/05/2009            |
      | Type/Sub-Type            | SSU                   |
      | Active/Inactive          | Active                |
      | Status                   | Information Requested |
      | Unique Message Reference | 2098#QUICKPAY         |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Type/Sub-Type            | SSU           |
      | Active/Inactive          | Active        |
      | Status                   | No Response   |
      | Unique Message Reference | 2098#QUICKPAY |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value             |
      | Date From                | 01/05/2009        |
      | Type/Sub-Type            | SSU               |
      | Active/Inactive          | Active            |
      | Status                   | Release Requested |
      | Unique Message Reference | 2098#QUICKPAY     |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "SSU Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    #And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | SSU                 |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | 2098#QUICKPAY       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value            |
      | Date From                | 01/05/2009       |
      | Type/Sub-Type            | SSU              |
      | Active/Inactive          | Active           |
      | Status                   | Reject Requested |
      | Unique Message Reference | 2098#QUICKPAY    |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "Rejected Alert(s)" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page

    And I logout

    Examples:
      | XML SOAP File          |
      | 2098_SOAP_QUICKPAY.xml |


  Scenario Outline: SARIE MX message with 2 alert, one Compliance and other Payment Operations domains
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Type/Sub-Type   | Compliance |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Message ID      | remembered |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value        |
      | Date From                | 01/05/2009   |
      | Type/Sub-Type            | Compliance   |
      | Active/Inactive          | Active       |
      | Status                   | New          |
      | Unique Message Reference | SARIEMX#2098 |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | Compliance          |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | SARIEMX#2098        |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Pending/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value             |
      | Date From                | 01/05/2009        |
      | Type/Sub-Type            | Compliance        |
      | Active/Inactive          | Active            |
      | Status                   | Release Requested |
      | Unique Message Reference | SARIEMX#2098      |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Completed/Payment Ops Pending" on Transaction Secondary Status Page


    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value              |
      | Date From                | 01/05/2009         |
      | Type/Sub-Type            | Payment Operations |
      | Active/Inactive          | Active             |
      | Status                   | New                |
      | Unique Message Reference | SARIEMX#2098       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Completed/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value               |
      | Date From                | 01/05/2009          |
      | Type/Sub-Type            | Payment Operations  |
      | Active/Inactive          | Active              |
      | Status                   | Under Investigation |
      | Unique Message Reference | SARIEMX#2098        |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Completed/Payment Ops Pending" on Transaction Secondary Status Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value              |
      | Date From                | 01/05/2009         |
      | Type/Sub-Type            | Payment Operations |
      | Active/Inactive          | Active             |
      | Status                   | Release Requested  |
      | Unique Message Reference | SARIEMX#2098       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I get Transaction ID from Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I search remembered transaction ID on Transaction Secondary Status Page
    And I assert that remembered transaction secondary status is "" on Transaction Secondary Status Page
    And I assert that Transaction Secondary Status for Compliance and Payment Ops Domains is "Compliance Completed/Payment Ops Completed" on Transaction Secondary Status Page

    And I logout

    Examples:
      | XML SOAP File         |
      | 2098_SOAP_SARIEMX.xml |