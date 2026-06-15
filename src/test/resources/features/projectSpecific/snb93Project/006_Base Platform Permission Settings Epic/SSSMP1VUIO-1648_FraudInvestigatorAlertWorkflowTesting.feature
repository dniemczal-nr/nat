#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1648 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1648
@snb_apps_93_2.4.0
@snb_apps_93_006

Feature: SSSMP1VUIO-1648 - Fraud Investigator Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Fraud Investigator can perform Assign and Request Release and Request Reject from Under Investigation and does not see Investigation Required action after that
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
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
    And I assert that Key Action "Request Reject" is present on Alert Details Page
    And I assert that Key Action "Request Release" is present on Alert Details Page
    And I assert that Key Action "Request Information" is present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    #MAKING REQUEST REJECT/Release ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName2>" group on the Search EIM User Page
    And I assert that Alert status is "<Status2>"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #Negative testing to ensure Fraud Investigator does not have visibility on Investigation Required key action
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Release" is not present on Alert Details Page
    And I assert that Key Action "Reject" is not present on Alert Details Page
    Then I am logging out

    Examples:
      | alerts | users              | GroupName                | GroupName2             | Domain | Action1         | Status2           | DataSource   |
      | W%     | fraud_investigator | Fraud Investigator Group | Fraud Supervisor Group | Fraud  | Request Reject  | Reject Requested  | PreScreening |
      | W%     | fraud_investigator | Fraud Investigator Group | Fraud Supervisor Group | Fraud  | Request Release | Release Requested | PreScreening |


  Scenario Outline: Verify if Fraud Investigator can Request Release and Request Reject from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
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
    #Ensure Fraud Investigator does not see Information Received
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    #perform No Response
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName1>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I assert that Key Action "Request Reject" is present on Alert Details Page
    And I assert that Key Action "Request Release" is present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I select key action type: "<ActionFromNoResponse1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName3>" group on the Search EIM User Page
    And I assert that Alert status is "<Status4>"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | alerts | users              | GroupName1               | Domain | ActionFromNoResponse1 | GroupName3             | Status4           | DataSource   |
      | W%     | fraud_investigator | Fraud Investigator Group | Fraud  | Request Release       | Fraud Supervisor Group | Release Requested | PreScreening |
      | W%     | fraud_investigator | Fraud Investigator Group | Fraud  | Request Reject        | Fraud Supervisor Group | Reject Requested  | PreScreening |

  Scenario Outline: Verify if Fraud Investigator can Request Information from No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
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
    And I search and select for "%Fraud%" user in "<GroupName1>" group on the Search EIM User Page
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
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    Then I am logging out


    Examples:
      | alerts | users              | Status | GroupName1               | Domain | DataSource   |
      | W%     | fraud_investigator | New    | Fraud Investigator Group | Fraud  | PreScreening |



