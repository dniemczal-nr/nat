#clean verify -Dcucumber.filter.tags=@SNBFeature6 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature6
@screenshot

Feature: 06_verifyIfEmailMessageIsSentForAlertWithInformationRequestedStatus
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if email message is sent for Alert with Information Requested status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/05/2009      |
      | Alert ID         | %W%             |
      | Active/Inactive  | Active          |
      | Status           | New             |
    And I select the first not locked not assigned alert on All Alert Page
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I send Email to "test@netreveal.ai" on Alert Details Page
    And I assert that following action: "Email" is present on Alert Audit Log page
    And I assert that remembered email is present on Alert Details Page
    And I send Email to "test@netreveal.ai" on All Alerts Page
    Then I assert that "Workflow action completed" label is present on All Alerts Page

    Examples:
      | users | Action  | Action1             |
      | admin | Assign  | Request Information |