#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-213 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080

#@Background

#@snb_apps_93
#@SSSMP1VUIO-2303_BTInv
#@snb_apps_93_2.02.0
#@snb_apps_93_006


Feature: SSSMP1VUIO-2303-Bank Trade Investigator Alert Workflow permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Verify if Bank Trade Investigator can perform Assign and Request Release and Request Reject from Under Investigation and does not see Investigation Required action after that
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
    #Negative testing to ensure Investigator does not have visibility on Investigation Required key action
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    
    Examples:
      | alerts | users                      | GroupName                        | GroupName2                     | Domain        | Action1        | Status2          | DataSource |
      | W%     | Import_LC_investigator     | Import LC Investigator Group     | Import LC Supervisor Group     | Import LC     | Request Reject | Reject Requested | BankTrade  |
      | W%     | Export_LC_investigator     | Export LC Investigator Group     | Export LC Supervisor Group     | Export LC     | Request Reject | Reject Requested | BankTrade  |
      | W%     | Incoming_coll_investigator | Incoming Coll Investigator Group | Incoming Coll Supervisor Group | Incoming Coll | Request Reject | Reject Requested | BankTrade  |
      | W%     | outgoing_coll_investigator | Outgoing Coll Investigator Group | Outgoing Coll Supervisor Group | Outgoing Coll | Request Reject | Reject Requested | BankTrade  |
      | W%     | Inward_LG_investigator     | Inward LG Investigator Group     | Inward LG Supervisor Group     | Inward LG     | Request Reject | Reject Requested | BankTrade  |
      | W%     | Outward_LG_investigator    | Outward LG Investigator Group    | Outward LG Supervisor Group    | Outward LG    | Request Reject | Reject Requested | BankTrade  |
  
  Scenario Outline: Verify if Bank Trade Investigator can Request Release and Request Reject from No Response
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
    #Ensure Investigator does not see Information Received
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
      | alerts | users                      | GroupName1                       | Domain        | ActionFromNoResponse1 | GroupName3                     | Status4           | DataSource |
      | W%     | Import_LC_investigator     | Import LC Investigator Group     | Import LC     | Request Release       | Import LC Supervisor Group     | Release Requested | BankTrade  |
      | W%     | Export_LC_investigator     | Export LC Investigator Group     | Export LC     | Request Release       | Export LC Supervisor Group     | Release Requested | BankTrade  |
      | W%     | Incoming_coll_investigator | Incoming Coll Investigator Group | Incoming Coll | Request Release       | Incoming Coll Supervisor Group | Release Requested | BankTrade  |
      | W%     | outgoing_coll_investigator | Outgoing Coll Investigator Group | Outgoing Coll | Request Release       | Outgoing Coll Supervisor Group | Release Requested | BankTrade  |
      | W%     | Inward_LG_investigator     | Inward LG Investigator Group     | Inward LG     | Request Release       | Inward LG Supervisor Group     | Release Requested | BankTrade  |
      | W%     | Outward_LG_investigator    | Outward LG Investigator Group    | Outward LG    | Request Release       | Outward LG Supervisor Group    | Release Requested | BankTrade  |
  
  Scenario Outline: Verify if Investigator can Request Information from No Response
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
    And I search and select for "%<users>%" user in "<GroupName1>" group on the Search EIM User Page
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
      | alerts | users                      | Status | GroupName1                       | Domain        | DataSource |
      | W%     | Import_LC_investigator     | New    | Import LC Investigator Group     | Import LC     | BankTrade  |
      | W%     | Export_LC_investigator     | New    | Export LC Investigator Group     | Export LC     | BankTrade  |
      | W%     | Incoming_coll_investigator | New    | Incoming Coll Investigator Group | Incoming Coll | BankTrade  |
      | W%     | outgoing_coll_investigator | New    | Outgoing Coll Investigator Group | Outgoing Coll | BankTrade  |
      | W%     | Inward_LG_investigator     | New    | Inward LG Investigator Group     | Inward LG     | BankTrade  |
      | W%     | Outward_LG_investigator    | New    | Outward LG Investigator Group    | Outward LG    | BankTrade  |
