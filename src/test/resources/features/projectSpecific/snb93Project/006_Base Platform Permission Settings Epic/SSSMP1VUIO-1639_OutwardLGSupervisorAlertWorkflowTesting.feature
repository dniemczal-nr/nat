#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1639 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1639
@snb_apps_93_2.02.0
#moving to 005 for time savings
@snb_apps_93_005


Feature: SSSMP1VUIO-1639-Outward LG Supervisor Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Negative test for Outward LG Supervisor from Under Investigation status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Outward LG Investigator Group         | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    Then I am logging out

    Examples:
      | users                  | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | W%     | Payment Operations | QuickPay    |

  Scenario Outline: 2 - Negative test for Outward LG Supervisor from Information Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Outward LG Investigator Group         | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | <Alerts>              |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
      | Data Source     | <DataSource>          |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "Information Requested" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page
    Then I am logging out

    Examples:
      | users                  | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | W%     | Payment Operations | QuickPay    |

  Scenario Outline: 3 - Negative test for Outward LG Supervisor from No Response status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Outward LG Investigator Group         | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Execute No Response action
    And I click button with label: "No Response"
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | No Information Provided | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Outward LG Investigator Group         | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Login as Outward LG Supervisor
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | No Response  |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "No Response" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    Then I am logging out

    Examples:
      | users                  | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | W%     | Payment Operations | QuickPay    |


  Scenario Outline: 4 - Positive test Investigation Required for Outward LG Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outward LG Supervisor
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Investigation Required action
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"
    Then I am logging out

    Examples:
      | users                  | Action          | Status            | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | Request Release | Release Requested | W%     | Outward LG         | BankTrade   |
      | outward_lg_supervisor  | Request Reject  | Reject Requested  | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | Request Release | Release Requested | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | Request Release | Release Requested | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | Request Release | Release Requested | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | Request Release | Release Requested | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | Request Release | Release Requested | W%     | Payment Operations | QuickPay    |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | W%     | Payment Operations | QuickPay    |


  Scenario Outline: 5 - Positive test Reject,Release for Outward LG Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outward LG Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Assert
    And I assert that Key Action "<FinalAction>" is present on Alert Details Page
    Then I am logging out

    Examples:
      | users                  | Action          | Status            | FinalAction | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | Request Release | Release Requested | Release     | W%     | Outward LG         | BankTrade   |
      | outward_lg_supervisor  | Request Reject  | Reject Requested  | Reject      | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | Request Release | Release Requested | Release     | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | Request Release | Release Requested | Release     | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | Request Release | Release Requested | Release     | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | Request Release | Release Requested | Release     | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | Request Release | Release Requested | Release     | W%     | Payment Operations | QuickPay    |
    #  | payment_ops_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Payment Operations | QuickPay    |

  Scenario Outline: 6 - Positive test for Outward LG Supervisor execute Investigation Required from Escalation Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Outward LG Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    Then I am logging out
    #login as Payment Ops Supervisor
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                |
      | Date From       | 01/05/2009           |
      | Alert ID        | <Alerts>             |
      | Active/Inactive | Active               |
      | Status          | Escalation Requested |
      | Data Source     | <DataSource>         |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "Escalation Requested" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Investigation Required action
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"
    Then I am logging out


    Examples:
      | users                  | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | W%     | Payment Operations | QuickPay    |

  Scenario Outline: 7 - Positive test Reject for Outward LG Supervisor from Reject Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outward LG Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
#    #execute Reject action
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    Then I am logging out

    Examples:
      | users                  | Action         | Status           | Alerts | Domain             | DataSource  |
      | outward_lg_supervisor  | Request Reject | Reject Requested | W%     | Outward LG         | BankTrade   |
    #  | payment_ops_supervisor | Request Reject | Reject Requested | W%     | Payment Operations | SarieMX     |
    #  | payment_ops_supervisor | Request Reject | Reject Requested | W%     | Payment Operations | SWIFT       |
    #  | payment_ops_supervisor | Request Reject | Reject Requested | W%     | Payment Operations | SARIE       |
    #  | payment_ops_supervisor | Request Reject | Reject Requested | W%     | Payment Operations | MoneyGram   |
    #  | payment_ops_supervisor | Request Reject | Reject Requested | W%     | Payment Operations | QuickPay    |


  Scenario Outline: 8 - Positive test Release for Outward LG Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | BankTrade    |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "Outward LG" value
    And I filter results by "Data source" column with "<DataSource>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    Then I am logging out
    #login as Outward LG Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #execute Release action
    And I select key action type: "Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    Then I am logging out

    Examples:
      | users                  | Action          | Status            | Domain             | DataSource  |
      | outward_lg_supervisor  | Request Release | Release Requested | Outward LG         | BankTrade   |
#      | payment_ops_supervisor | Request Release | Release Requested | Payment Operations | SarieMX     |
#      | payment_ops_supervisor | Request Release | Release Requested | Payment Operations | SWIFT       |
#      | payment_ops_supervisor | Request Release | Release Requested | Payment Operations | SARIE       |
#      | payment_ops_supervisor | Request Release | Release Requested | Payment Operations | MoneyGram   |
#      | payment_ops_supervisor | Request Release | Release Requested | Payment Operations | QuickPay    |

  Scenario Outline: 9 - Escalated Alert - Positive test for Outward LG Supervisor to perform Escalate to Compliance
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Type/Sub-Type   | Outward LG         |
      | Data Source     | <DataSource>       |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outward LG Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%_%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Outward LG Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%_%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    Then I am logging out
    #login as Outward LG Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                |
      | Date From       | 01/05/2009           |
      | Active/Inactive | Active               |
      | Status          | Escalation Requested |
      | Type/Sub-Type   | Outward LG           |
      | Data Source     | <DataSource>         |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Alert status is "Compliance Confirmation"
    Then I am logging out

    Examples:
      | users                     | DataSource  |
      | outward_lg_supervisor     | BankTrade   |
    #  | payment_ops_supervisor    | SarieMX     |
    #  | payment_ops_supervisor    | SWIFT       |
    #  | payment_ops_supervisor    | SARIE       |
    #  | payment_ops_supervisor    | MoneyGram   |
    #  | payment_ops_supervisor    | QuickPay    |