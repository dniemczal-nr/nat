#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-262

@Background

@snb_apps_93
@SSSMP1VUIO-2303_BTSupOutgoingColl
@snb_apps_93_2.02.0
@snb_apps_93_006


Feature: SSSMP1VUIO-2303-Bank Trade Supervisor Outgoing Coll Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Negative test for Bank Trade Supervisor Outgoing Coll from Under Investigation status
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
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Outgoing Coll Supervisor Group          | GROUP_ID            |
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page

    Examples:
      | users                    | Alerts    |  Domain           | DataSource  |
      | outgoing_coll_supervisor | W%        |  Outgoing Coll    | BankTrade   |

  Scenario Outline: 2 - Negative test for Bank Trade Supervisor Outgoing Coll from Information Requested status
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
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Outgoing Coll Supervisor Group          | GROUP_ID            |
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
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
    And I wait here for: "5" seconds
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page

    Examples:
      | users                    | Alerts    |  Domain          | DataSource  |
      | outgoing_coll_supervisor | W%        |  Outgoing Coll   | BankTrade   |

  Scenario Outline: 3 - Negative test for Bank Trade Supervisor Outgoing Coll from No Response status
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
      | VALUE                               | DROPDOWN FIELD NAME |
      | Outgoing Coll Investigator Group    | GROUP_ID            |
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "System User" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Execute No Response action
    And I hove over Key Actions button
    And I click button with label: "No Response"
    And I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME              |
      | No Information Provided     | REASON_CODE                      |
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME              |
      | Outgoing Coll Investigator Group       | GROUP_ID                         |
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Login as PSupervisor Outgoing Coll
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page

    Examples:
      | users                    | Alerts    |  Domain           | DataSource  |
      | outgoing_coll_supervisor | W%        |  Outgoing Coll    | BankTrade   |


  Scenario Outline: 4 - Positive test Investigation Required for Bank Trade Supervisor Outgoing Coll from Reject Requested, Release Requested status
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
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Outgoing Coll Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outgoing Coll Supervisor Group
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Investigation Required action
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I select value: "Outgoing Coll Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"

    Examples:
      | users                           | Action          | Status             |  Alerts    |  Domain                | DataSource    |
      | outgoing_coll_supervisor        | Request Release | Release Requested  |  W%        |  Outgoing Coll         | BankTrade     |
      | outgoing_coll_supervisor        | Request Reject  | Reject Requested   |  W%        |  Outgoing Coll         | BankTrade     |


  Scenario Outline: 5 - Positive test Reject, Release for Bank Trade Supervisor Outgoing Coll from Reject Requested, Release Requested status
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
#    And I select value: "Outgoing Coll Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Outgoing%" user in "Outgoing Coll Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outgoing Coll Supervisor Group
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Assert
    And I assert that Key Action "<FinalAction>" is present on Alert Details Page

    Examples:
      | users                    | Action          | Status            | FinalAction | Alerts | Domain           | DataSource   |
      | outgoing_coll_supervisor | Request Release | Release Requested | Release     | W%     | Outgoing Coll    | BankTrade    |
      | outgoing_coll_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Outgoing Coll    | BankTrade    |


  Scenario Outline: 6 - Positive test Reject for Bank Trade Supervisor Outgoing Coll from Reject Requested status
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
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST REJECT ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Outgoing%" user in "Outgoing Coll Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Outgoing Coll Supervisor Group
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #execute Reject action
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"

    Examples:
      | users                    | Action         | Status           | Alerts | Domain         | DataSource |
      | outgoing_coll_supervisor | Request Reject | Reject Requested | W%     | Outgoing Coll  | BankTrade  |


  Scenario Outline: 7 - Positive test Release for Bank Trade Supervisor Outgoing Coll from Release Requested status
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
#    And I filter results by "Data source" column with "BankTrade" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Outgoing Coll Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%Outgoing%" user in "Outgoing Coll Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%Outgoing%" user in "Outgoing Coll Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    Then I am logging out
    #login as Bank Trade Supervisor Outgoing Coll
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Release Action
    And I hove over Key Actions button
    And I select key action type: "<FinalAction>"
    And I select value: "<Reason>" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "<FinalStatus>"

    Examples:
      | users                    | Action          | Status            | FinalAction | Alerts | Domain        | Reason | FinalStatus | DataSource  |
      | outgoing_coll_supervisor | Request Release | Release Requested | Release     | W%     | Outgoing Coll | Others | Released    | BankTrade   |
