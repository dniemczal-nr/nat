#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-265

@Background

@snb_apps_93
@SSSMP1VUIO-265
@snb_apps_93_2.02.0
@snb_apps_93_006

Feature: SSSMP1VUIO-265-Compliance Investigator Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Compliance Alert - Positive test Request Release, Request Reject for Compliance Investigator from New-Under Investigation status and Negative test after the alert is moved to Release/Reject Requested statuses
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Compliance Investigator Group           | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "<ExpectedStatus>"
    #Negative test to ensure Release/Reject action is not available for Compliance Investigator
    And I assert that Key Action "<FinalAction>" is not present on Alert Details Page

    Examples:
      | users                   |  Domain                |  Action            | ExpectedStatus        | FinalAction       | DataSource |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SarieMX    |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SarieMX    |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SWIFT      |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SWIFT      |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SARIE      |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SARIE      |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | MoneyGram  |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | MoneyGram  |
    #  | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | QuickPay   |
    #  | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | QuickPay   |

  Scenario Outline: 2 - Compliance Alert - Testing from Information Requested status and from No Response to Release/Reject Requested statuses
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Compliance Investigator Group           | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Negative check to ensure Compliance Investigator does not have Information Received Action
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    #Execute No Response Action
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Execute Request Release/Reject from No Response
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "<ExpectedStatus>"
    #Negative test to ensure Release/Reject action is not available for Compliance Investigator
    And I assert that Key Action "<FinalAction>" is not present on Alert Details Page


    Examples:
      | users                   |  Domain                |  Action            | ExpectedStatus        | FinalAction       | DataSource |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SarieMX    |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SarieMX    |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SWIFT      |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SWIFT      |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | SARIE      |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | SARIE      |
      | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | MoneyGram  |
      | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | MoneyGram  |
    #  | compliance_investigator |  Compliance            |  Request Release   | Release Requested     | Release           | QuickPay   |
    #  | compliance_investigator |  Compliance            |  Request Reject    | Reject Requested      | Reject            | QuickPay   |

  Scenario Outline: 3 - Compliance Alert - Positive Test Request Information from No Response status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Compliance Investigator Group           | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Negative check to ensure Compliance Investigator does not have Information Received Action
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    #Execute No Response Action
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Execute Request Information from No Response
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"


    Examples:
      | users                   |  Domain                | DataSource  |
      | compliance_investigator |  Compliance            | SarieMX     |
      | compliance_investigator |  Compliance            | SWIFT       |
      | compliance_investigator |  Compliance            | SARIE       |
      | compliance_investigator |  Compliance            | MoneyGram   |
    #  | compliance_investigator |  Compliance            | QuickPay    |


  Scenario Outline: 4 - Escalated alert - Positive test Compliance Request Release, Compliance Request Reject for Compliance Investigator from Compliance Confirmation status and Negative test after the alert is moved to Release/Reject Requested statuses
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    Then I am logging out
    #login as Compliance Investigator
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Compliance Request Release/Reject action
    And I hove over Key Actions button
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "<ExpectedStatus>"
    #Negative test to ensure Release/Reject action is not available for Compliance Investigator
    And I assert that Key Action "<FinalAction>" is not present on Alert Details Page

    Examples:
      | users                   | Status                  | Alerts | Domain     | Action                     | ExpectedStatus    | FinalAction | DataSource |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Release | Release Requested | Release     | SarieMX    |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Reject  | Reject Requested  | Reject      | SarieMX    |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Release | Release Requested | Release     | SWIFT      |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Reject  | Reject Requested  | Reject      | SWIFT      |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Release | Release Requested | Release     | SARIE      |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Reject  | Reject Requested  | Reject      | SARIE      |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Release | Release Requested | Release     | MoneyGram  |
      | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Reject  | Reject Requested  | Reject      | MoneyGram  |
    #  | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Release | Release Requested | Release     | QuickPay   |
    #  | compliance_investigator | Compliance Confirmation | W%     | Compliance | Compliance Request Reject  | Reject Requested  | Reject      | QuickPay   |

  Scenario Outline: 5 - Escalated alert - Test Compliance Request Information from Compliance Confirmation
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I filter results by "Data source" column with "<DataSource>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    Then I am logging out
    #login as Compliance Investigator
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I filter results by "Data source" column with "<DataSource>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
     #Execute Request Information from No Response
    And I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
     #Negative check to ensure Compliance Investigator does not have Compliance Information Received Action
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    #Execute Compliance No Response Action
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "<Status>"


    Examples:
      | users                     | Status                   |  Alerts    |  Domain        | DataSource  |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SarieMX     |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SWIFT       |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SARIE       |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | MoneyGram   |
    #  | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | QuickPay    |

  Scenario Outline: 6 - Escalated Alert - Positive test for Compliance Investigator to execute Invalid Escalation
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I filter results by "Data source" column with "<DataSource>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    Then I am logging out
    #login as Compliance Investigator
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I filter results by "Data source" column with "<DataSource>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Invalid Escalation Action
    And I hove over Key Actions button
    And I select key action type: "Invalid Escalation"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"

    Examples:
      | users                     | Status                   |  Alerts    |  Domain        | DataSource  |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SarieMX     |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SWIFT       |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | SARIE       |
      | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | MoneyGram   |
    #  | compliance_investigator   | Compliance Confirmation  |  W%        |  Compliance    | QuickPay    |