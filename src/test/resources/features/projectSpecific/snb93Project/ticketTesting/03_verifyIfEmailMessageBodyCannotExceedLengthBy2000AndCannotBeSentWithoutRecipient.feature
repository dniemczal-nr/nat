#clean verify -Dcucumber.filter.tags=@SNBFeature3 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature3
@screenshot

Feature: 03_verifyIfEmailMessageBodyCannotExceedLengthBy2000AndCannotBeSentWithoutRecipient
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if email message body cannot cannot exceed length by 2000 and cannot be sent without recipient
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<typeSubType>" value
    And I filter results by "Status" column with "<Status>" value
    And I open alert in status "<Status>" on All Alerts Page
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Error message "CFG-10021 - To is mandatory" is visible on Alert Details Page
    And I enter value: "test@netreveal.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2001.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Error message "CFG-10027 - Body exceeds maximum length of 2,000" is visible on Alert Details Page
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users |alerts| typeSubType           | Status | Action  | Action1             |
      | admin |W%    | Transaction filtering | New    | Assign  | Request Information |
