#clean verify -Dcucumber.filter.tags=@SNBWFAWizardScreenPaymentOperations -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@TestOnDemand102
@SNBWFAWizardScreenPaymentOperations
@screenshot

Feature: 63-Workflow Action Wizard Screens By Domain And Action Name-Payment Operations Domain
    Background:

      Given I open NetReveal Environment
      Scenario Outline: Verify if after logging in as admin the user can see different wizard screens depends on workflow actions on Payment Operations Alert

        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am searching for alert with ID "<alerts>" on all alerts page
        And I filter results by "Type/Sub-Type" column with "Payment Operations" value
        And I filter results by "Status" column with "New" value
        And I open alert in status "New" on All Alerts Page
        #Checking Investigator wizard screen
        And I select key action type: "Assign"
        And I see following values in dropdown field
          | VALUE                                    | DROPDOWN FIELD NAME              |
          | Payment Operations Investigator Group    | GROUP_ID                         |
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        #Checking Query Team Wizard Screen
        And I select key action type: "Request Information"
        And I see following values in dropdown field
          | VALUE                     | DROPDOWN FIELD NAME              |
          | Query Team Group          | GROUP_ID                         |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        #Go back to Under Investigation status
        And I select key action type: "Information Received"
        And I see following values in dropdown field
          | VALUE                                      | DROPDOWN FIELD NAME              |
          | Payment Operations Investigator Group      | GROUP_ID                         |
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Alert status is "Under Investigation"
        #Request Escalation
        And I hove over Key Actions button
        And I select key action type: "Request Escalation"
        And I see following values in dropdown field
          | VALUE                                    | DROPDOWN FIELD NAME              |
          | Payment Operations Supervisor Group      | GROUP_ID                         |
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Alert status is "Escalation Requested"
        #Test Compliance escalation wizard screen
        And I select key action type: "Escalate to Compliance"
        And I see following values in dropdown field
          | VALUE                                    | DROPDOWN FIELD NAME              |
          | Compliance Investigator Group            | GROUP_ID                         |
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Alert status is "Compliance Confirmation"
        #Test Invalid escalation back to original investigator wizard screen
        And I select key action type: "Invalid Escalation"
        And I see following values in dropdown field
          | VALUE                                    | DROPDOWN FIELD NAME              |
          | Payment Operations Investigator Group    | GROUP_ID                         |
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Alert status is "Under Investigation"
        Examples:
          | users |alerts|
          | admin |W%    |
