#clean verify -Dcucumber.filter.tags=@SNBWFANoResponseFromInformationRequested -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@TestOnDemand102
@SNBWFANoResponseFromInformationRequested
@screenshot

Feature: 343-Workflow Action No-Response From Information-Requested
    Background:

      Given I open NetReveal Environment
      Scenario Outline: Verify if after logging in as admin the user can perform No Response from Information Requested Alert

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
        #Execute No Response action
        And I hove over Key Actions button
        And I click button with label: "No Response"
        And I see following values in dropdown field
          | VALUE                                      | DROPDOWN FIELD NAME              |
          | Payment Operations Investigator Group      | GROUP_ID                         |
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I see following values in dropdown field
          | VALUE                       | DROPDOWN FIELD NAME              |
          | No Information Provided     | REASON_CODE                      |
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "No Response"
        And I navigate to "Audit Log" tab on TF Alert Details Page
        #Check audit log
        Then I assert that following action: "No Response" is present on Alert Audit Log page
        Then I assert that following reason: "No Information Provided" is present on Alert Audit Log page
        Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
        Examples:
          | users |alerts|
          | admin |W%    |