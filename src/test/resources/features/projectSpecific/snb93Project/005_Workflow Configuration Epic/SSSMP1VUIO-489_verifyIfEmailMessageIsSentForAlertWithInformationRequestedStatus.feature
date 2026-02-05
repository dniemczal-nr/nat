#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-489 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-489
@snb_apps_93_1.3.0
@snb_apps_93_005

Feature: SSSMP1VUIO-489-Confirm if an email message is sent for alerts with 'Information Requested' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline:  Verify if email message is sent for Alert with Information Requested status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I filter results by "Realtime Message ID" column with "<RT>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Workflow completion success message is visible on Alert Details Page
    When I go to the the Audit Log on Alert Details Page
    #Check audit log
    Then I assert that following action: "<Action1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    Then I am logging out


    Examples:
      | users | Action | Action1             | Reason1                          | AuditFromStatus1    | AuditToStatus1        | Domain1            | TypeSubType        | RT                      | Group                                 |
      | admin | Assign | Request Information | Transaction Information Required | Under Investigation | Information Requested | Payment Operations | Payment Operations | BEAST_REST_TEST_26      | Payment Operations Investigator Group |
      | admin | Assign | Request Information | Transaction Information Required | Under Investigation | Information Requested | Compliance         | Compliance         | BEAST_REST_TEST_OFAC006 | Compliance Investigator Group         |


  Scenario Outline:  Verify if Request Information after No Response Action is taken
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I filter results by "Realtime Message ID" column with "<RT>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I hove over Key Actions button
    #Execute No Response action
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I navigate to "Audit Log" tab on TF Alert Details Page
    #Check audit log
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following reason: "No Information Provided" is present on Alert Audit Log page
    And I hove over Key Actions button
     #MAKING REQUEST INFORMATION ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Workflow completion success message is visible on Alert Details Page
    When I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    Then I am logging out


    Examples:
      | users | Action      | Action1             | Reason1                          | AuditFromStatus1 | AuditToStatus1        | Domain1            | RT                      | Group                                 | TypeSubType        |
      | admin | No Response | Request Information | Transaction Information Required | No Response      | Information Requested | Payment Operations | BEAST_REST_TEST_26      | Payment Operations Investigator Group | Payment Operations |
      | admin | No Response | Request Information | Transaction Information Required | No Response      | Information Requested | Compliance         | BEAST_REST_TEST_OFAC006 | Compliance Investigator Group         | Compliance         |
