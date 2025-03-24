#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-343 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background


@snb_apps_93
@SSSMP1VUIO-610
@snb_apps_93_1.3.0
@screenshot

Feature: SSSMP1VUIO-610-Restrict Compliance user from executing action on non Compliance alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1-Verify if Compliance Investigator cannot perform Assign from New alert
    When I log into NetReveal as "compliance_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/11/2024 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "<Action>"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page


    Examples:
      | TypeSubType        | Action |
      | Payment Operations | Assign |
      | AML                | Assign |

  Scenario Outline: 2-Verify if Compliance Investigator cannot perform anything from Under Investigation
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I logout
    #login as compliance investigator
    When I log into NetReveal as "compliance_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Active/Inactive | Active              |
      | Status          | Under Investigation |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Verify if Compliance Investigator cannot perform anything from Under Investigation
    And I select key action type: "Request Reject"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page
    And I select key action type: "Request Release"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page


    Examples:
      | Domain             | Group                                 |
      | Payment Operations | Payment Operations Investigator Group |
      | AML                | AML Investigator Group                |

  Scenario Outline: 3-Verify if Compliance Investigator cannot perform anything from Information Requested
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value         |
      | Date From       | 01/11/2024    |
      | Alert ID        | %W%           |
      | Active/Inactive | Active        |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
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
    And I logout
    #login as compliance investigator
    When I log into NetReveal as "compliance_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | %W%                   |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Verify if Compliance Investigator cannot perform anything from Information Requested
    And I select key action type: "No Response"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page

    Examples:
      | Domain             | Group                                 |
      | Payment Operations | Payment Operations Investigator Group |
      | AML                | AML Investigator Group                |

  Scenario Outline: 4-Verify if Compliance Investigator cannot perform anything from No Response
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value         |
      | Date From       | 01/11/2024    |
      | Alert ID        | %W%           |
      | Active/Inactive | Active        |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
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
    #Execute No Response action
    And I hove over Key Actions button
    And I click button with label: "No Response"
    And I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME              |
      | No Information Provided     | REASON_CODE                      |
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME              |
      | <Group>      | GROUP_ID                         |
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I logout
    #login as compliance investigator
    When I log into NetReveal as "compliance_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | %W%                   |
      | Active/Inactive | Active                |
      | Status          | No Response           |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Verify if Compliance Investigator cannot perform anything from No Response
    And I select key action type: "Request Reject"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page
    And I select key action type: "Request Release"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page

    Examples:
      | Domain             | Group                                 |
      | Payment Operations | Payment Operations Investigator Group |
      | AML                | AML Investigator Group                |


  Scenario Outline: 5-Verify if Compliance Supervisor cannot perform anything from Release/Reject Requested
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I search and select for "%_%" user in "<Group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "<Group2>" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I logout
    #login as compliance supervisor
    When I log into NetReveal as "compliance_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | %W%                   |
      | Active/Inactive | Active                |
      | Status          | <Status>              |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Verify if Compliance Investigator cannot perform anything from Release/Reject Requested
    And I hove over Key Actions button
    And I select key action type: "<Action2>"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page
    And I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page

    Examples:
      | Domain             | Group1                                 |  Action1             |  Group2                                  | Status                  | Action2   |
      | Payment Operations | Payment Operations Investigator Group  |  Request Release     |  Payment Operations Supervisor Group     | Release Requested       | Release   |
      | Payment Operations | Payment Operations Investigator Group  |  Request Reject      |  Payment Operations Supervisor Group     | Reject Requested        | Reject    |
      | AML                | AML Investigator Group                 |  Request Release     |  AML Supervisor Group                    | Release Requested       | Release   |
      | AML                | AML Investigator Group                 |  Request Reject      |  AML Supervisor Group                    | Reject Requested        | Reject    |