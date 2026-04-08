#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1650 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1650
@snb_apps_93_2.03.0
@snb_apps_93_006


Feature: SSSMP1VUIO-1650-Legal Supervisor Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Negative test for Legal Supervisor from Under Investigation status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Legal Investigator Group | GROUP_ID            |
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page

    Examples:
      | users          | Alerts | Domain | DataSource |
      | legal_supervisor | W%     | Legal    | PreScreening    |
    #  | legal_supervisor | W%        |  Legal                   | QuickPay    |

  Scenario Outline: 2 - Negative test for Legal Supervisor from Information Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Legal Investigator Group | GROUP_ID            |
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "System User" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page

    Examples:
      | users          | Alerts | Domain | DataSource |
      | legal_supervisor | W%     | Legal    | PreScreening    |
    #  | legal_supervisor | W%        |  Legal                   | QuickPay    |

  Scenario Outline: 3 - Negative test for Legal Supervisor from No Response status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Legal Investigator Group | GROUP_ID            |
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "System User" user in "Query Team Group" group on the Search EIM User Page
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
      | VALUE                  | DROPDOWN FIELD NAME |
      | Legal Investigator Group | GROUP_ID            |
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Login as Payment Ops Supervisor
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page

    Examples:
      | users          | Alerts | Domain | DataSource |
      | legal_supervisor | W%     | Legal    | PreScreening    |
    #  | legal_supervisor | W%        |  Legal                   | QuickPay    |


  Scenario Outline: 4 - Positive test Investigation Required for Legal Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    And I select key action type: "Assign"
#    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Legal Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Payment Ops Supervisor
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Execute Investigation Required action
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"

    Examples:
      | users          | Action          | Status            | Alerts | Domain | DataSource |
      | legal_supervisor | Request Release | Release Requested | W%     | Legal    | PreScreening    |
    #  | legal_supervisor  | Request Reject  | Reject Requested   |  W%        |  Legal                   | QuickPay    |


  Scenario Outline: 5 - Positive test Reject,Release for Legal Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    And I select key action type: "Assign"
#    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Legal%" user in "Legal Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Payment Ops Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Assert
    And I assert that Key Action "<FinalAction>" is present on Alert Details Page

    Examples:
      | users          | Action          | Status            | FinalAction | Alerts | Domain | DataSource |
      | legal_supervisor | Request Release | Release Requested | Release     | W%     | Legal    | PreScreening    |
    #  | legal_supervisor | Request Release | Release Requested | Release     | W%     | Legal    | QuickPay   |
    #  | legal_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Legal    | QuickPay   |


  Scenario Outline: 6 - Positive test Reject for Legal Supervisor from Reject Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <Alerts>     |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Data source" column with "SarieMX" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    And I select key action type: "Assign"
#    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST REJECT ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Legal%" user in "Legal Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Payment Ops Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #execute Reject action
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    Examples:
      | users          | Action         | Status           | Alerts | Domain | DataSource |
      | legal_supervisor | Request Reject | Reject Requested | W%     | Legal    | PreScreening    |


  Scenario Outline: 7 - Positive test Release for Legal Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Data source" column with "SarieMX" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Legal Investigator%" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Legal%" user in "Legal Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    Then I am logging out
    #login as Legal Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Release Action
    And I select key action type: "<FinalAction>"
    And I select value: "<Reason>" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "<FinalStatus>"

    Examples:
      | users          | Action          | Status            | FinalAction | Alerts | Domain | Reason | FinalStatus | DataSource |
      | legal_supervisor | Request Release | Release Requested | Release     | W%     | Legal    | Others | Released    | PreScreening    |