#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-636 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@snb_apps_93
@SSSMP1VUIO-POLIGON
#@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-636-Import the list of internal BIC codes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if AML Investigator can perform Assign and <Action1>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
#Perform initial assign action
    And I select key action type: "<Action>"
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%AML%" user in "<GroupName1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "<Status1>"
#Request Information
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName2> | GROUP_ID            |
    And I search and select for "%System%" user in "<GroupName2>" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "<Status2>"
#perform No Response as admin
    And I select key action type: "<Action2>"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE        | DROPDOWN FIELD NAME |
      | <GroupName1> | GROUP_ID            |
    And I search and select for "%System%" user in "<GroupName1>" group on the Search EIM User Page
    And I assert that Alert status is "<Status3>"
    And I logout
#login again as AML Investigator to perform action from No Response status
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "<Status3>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "<ActionFromNoResponse1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName3>" group on the Search EIM User Page
    And I assert that Alert status is "<Status4>"
    Then I assert that Workflow completion success message is visible on Alert Details Page


    Examples:
      | alerts | users            | Action | Status | GroupName1             | GroupName2       | Status1             | Domain | Action1             | Status2               | Action2     | Status3     | ActionFromNoResponse1 | GroupName3           | Status4           |
      | W%     | aml_investigator | Assign | New    | AML Investigator Group | Query Team Group | Under Investigation | AML    | Request Information | Information Requested | No Response | No Response | Request Release       | AML Supervisor Group | Release Requested |
      | W%     | aml_investigator | Assign | New    | AML Investigator Group | Query Team Group | Under Investigation | AML    | Request Information | Information Requested | No Response | No Response | Request Reject        | AML Supervisor Group | Reject Requested  |