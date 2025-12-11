#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-263
@snb_apps_93_2.02.0
@snb_apps_93_006

Feature: SSSMP1VUIO-263-AML Investigator Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if AML Investigator can perform Assign and Request Release and Request Reject from Under Investigation and does not see Investigation Required action after that
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | <GroupName> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #MAKING REQUEST REJECT/Release ACTION ON ALERT
    When I hove over Key Actions button
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName2>" group on the Search EIM User Page
    And I assert that Alert status is "<Status2>"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #Negative testing to ensure AML Investigator does not have visibility on Investigation Required key action
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page

    Examples:
      | alerts | users            | GroupName              | GroupName2           | Domain | Action1         | Status2           | DataSource |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Reject  | Reject Requested  | SarieMX    |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | SarieMX    |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Reject  | Reject Requested  | SWIFT      |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | SWIFT      |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Reject  | Reject Requested  | SARIE      |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | SARIE      |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | MoneyGram  |
      | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | MoneyGram  |
    #  | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Reject  | Reject Requested  | QuickPay   |
    #  | W%     | aml_investigator | AML Investigator Group | AML Supervisor Group | AML    | Request Release | Release Requested | QuickPay   |


  Scenario Outline: Verify if AML Investigator can Request Release and Request Reject from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Perform initial assign action
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Ensure AML Investigator does not see Information Received
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    #perform No Response
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName1>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I select key action type: "<ActionFromNoResponse1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName3>" group on the Search EIM User Page
    And I assert that Alert status is "<Status4>"
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | alerts | users            | GroupName1             | Domain | ActionFromNoResponse1 | GroupName3           | Status4           | DataSource |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Release       | AML Supervisor Group | Release Requested | SarieMX    |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | SarieMX    |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Release       | AML Supervisor Group | Release Requested | SWIFT      |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | SWIFT      |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Release       | AML Supervisor Group | Release Requested | SARIE      |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | SARIE      |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | MoneyGram  |
      | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | MoneyGram  |
    #  | W%     | aml_investigator | AML Investigator Group | AML    | Request Release       | AML Supervisor Group | Release Requested | QuickPay   |
    #  | W%     | aml_investigator | AML Investigator Group | AML    | Request Reject        | AML Supervisor Group | Reject Requested  | QuickPay   |

  Scenario Outline: Verify if AML Investigator can Request Information from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Perform initial assign action
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%AML%" user in "<GroupName1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #perform No Response as admin
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName1>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Perform Request Information from No Response
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"


    Examples:
      | alerts | users            | Status | GroupName1             | Domain | DataSource  |
      | W%     | aml_investigator | New    | AML Investigator Group | AML    | SarieMX     |
      | W%     | aml_investigator | New    | AML Investigator Group | AML    | SWIFT       |
      | W%     | aml_investigator | New    | AML Investigator Group | AML    | SARIE       |
      | W%     | aml_investigator | New    | AML Investigator Group | AML    | MoneyGram   |
    #  | W%     | aml_investigator | New    | AML Investigator Group | AML    | QuickPay    |



