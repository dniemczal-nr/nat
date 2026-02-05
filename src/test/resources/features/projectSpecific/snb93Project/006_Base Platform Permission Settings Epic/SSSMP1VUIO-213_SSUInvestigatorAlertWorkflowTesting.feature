#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-213 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-213
@snb_apps_93_2.02.0
#moving to 005 for time savings
@snb_apps_93_005


Feature: SSSMP1VUIO-213-SSU Investigator Alert Workflow permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Verify if SSU Investigator can perform Assign and Request Release and Request Reject from Under Investigation and does not see Investigation Required action after that
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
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
    #Negative testing to ensure SSU Investigator does not have visibility on Investigation Required key action
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    
    Examples:
      | alerts | users            | GroupName              | GroupName2           | Domain | Action1         | Status2           | DataSource |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Reject  | Reject Requested  | SarieMX    |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Release | Release Requested | SarieMX    |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Reject  | Reject Requested  | SWIFT      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Release | Release Requested | SWIFT      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Reject  | Reject Requested  | SARIE      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Release | Release Requested | SARIE      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Reject  | Reject Requested  | MoneyGram  |
      | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Release | Release Requested | MoneyGram  |
      #  | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Reject  | Reject Requested  | QuickPay    |
      # | W%     | ssu_investigator | SSU Investigator Group | SSU Supervisor Group | SSU    | Request Release | Release Requested | QuickPay    |
  
  Scenario Outline: Verify if SSU Investigator can Request Release and Request Reject from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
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
    And I wait for end of the processing
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Ensure SSU Investigator does not see Information Received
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
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Release       | SSU Supervisor Group | Release Requested | SarieMX    |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Reject        | SSU Supervisor Group | Reject Requested  | SarieMX    |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Release       | SSU Supervisor Group | Release Requested | SWIFT      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Reject        | SSU Supervisor Group | Reject Requested  | SWIFT      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Release       | SSU Supervisor Group | Release Requested | SARIE      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Reject        | SSU Supervisor Group | Reject Requested  | SARIE      |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Release       | SSU Supervisor Group | Release Requested | MoneyGram  |
      | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Reject        | SSU Supervisor Group | Reject Requested  | MoneyGram  |
    #  | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Release       | SSU Supervisor Group | Release Requested | QuickPay    |
    #  | W%     | ssu_investigator | SSU Investigator Group | SSU    | Request Reject        | SSU Supervisor Group | Reject Requested  | QuickPay    |
  
  Scenario Outline: Verify if SSU Investigator can Request Information from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Perform initial assign action
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%SSU%" user in "<GroupName1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait for end of the processing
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
    And I wait for end of the processing
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    
    
    Examples:
      | alerts | users            | Status | GroupName1             | Domain | DataSource |
      | W%     | ssu_investigator | New    | SSU Investigator Group | SSU    | SarieMX    |
      | W%     | ssu_investigator | New    | SSU Investigator Group | SSU    | SWIFT      |
      | W%     | ssu_investigator | New    | SSU Investigator Group | SSU    | SARIE      |
      | W%     | ssu_investigator | New    | SSU Investigator Group | SSU    | MoneyGram  |
      #| W%     | ssu_investigator | New    | SSU Investigator Group | SSU    | QuickPay    |



