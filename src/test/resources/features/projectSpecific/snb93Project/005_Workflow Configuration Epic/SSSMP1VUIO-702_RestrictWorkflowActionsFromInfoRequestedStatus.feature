#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-702 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-702
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-702-Test Restriction of workflow action from Information Requested Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1- Test Restriction of workflow action from Information Requested Status for non escalated alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I am getting Alert ID from main content on Alert Details Page
    #Execute ASSIGN ACTION
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #Execute REQUEST INFORMATION ACTION
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is present on Alert Details Page
    And I assert that Key Action "Information Received" is present on Alert Details Page
    And I logout
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value             |
      | Date From       | 01/05/2009        |
      | Alert ID        | remembered        |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is present on Alert Details Page

    Examples:
      | users                           | Action |  TypeSubType        |  Group                                       |
      | compliance_investigator         | Assign |  Compliance         |  Compliance Investigator Group               |
      | payment_ops_investigator        | Assign |  Payment Operations |  Payment Operations Investigator Group       |
      | aml_investigator                | Assign |  AML                |  AML Investigator Group                      |
      | ssu_investigator                | Assign |  SSU                |  SSU Investigator Group                      |



  Scenario Outline: 2- Test Restriction of workflow action from Information Requested Status for non escalated alert with query team user
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I am getting Alert ID from main content on Alert Details Page
    #Execute ASSIGN ACTION
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #Execute REQUEST INFORMATION ACTION
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is present on Alert Details Page
    And I assert that Key Action "Information Received" is present on Alert Details Page
    And I logout
    When I log into NetReveal as "query_user"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value             |
      | Date From       | 01/05/2009        |
      | Alert ID        | remembered        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is present on Alert Details Page
    And I assert that Key Action "Information Received" is present on Alert Details Page


    Examples:
      | Action |  TypeSubType        | Group                                       |
      | Assign |  Compliance         |  Compliance Investigator Group              |
      | Assign |  Payment Operations | Payment Operations Investigator Group       |
      | Assign |  AML                | AML Investigator Group                      |
      | Assign |  SSU                | SSU Investigator Group                      |



  Scenario Outline: 3 - Escalated alert - Test Compliance Investigator action from Information Requested
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I am getting Alert ID from main content on Alert Details Page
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
    And I logout
    #login as Compliance Investigator
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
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
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance No Response" is present on Alert Details Page


    Examples:
      | users                     |   Alerts    |
      | compliance_investigator   |   W%        |

