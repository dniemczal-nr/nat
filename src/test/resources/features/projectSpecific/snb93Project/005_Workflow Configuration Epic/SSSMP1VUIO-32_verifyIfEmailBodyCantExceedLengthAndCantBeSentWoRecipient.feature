#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-32 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-32
@snb_apps_93_1.1.0
#@snb_apps_93_005 - disabled as it has been refactored to EmailWizard.feature


Feature: SSSMP1VUIO-32- Confirm if the email message body cannot exceed a length of 2000 and cannot be sent without a recipient

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if email message body cannot cannot exceed length by 2000 and cannot be sent without recipient
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Type/Sub-Type   | Payment Operations |
    And I wait for end of the processing
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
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
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    Then I am logging out

    Examples:
      | users | Action | Action1             |
      | admin | Assign | Request Information |
