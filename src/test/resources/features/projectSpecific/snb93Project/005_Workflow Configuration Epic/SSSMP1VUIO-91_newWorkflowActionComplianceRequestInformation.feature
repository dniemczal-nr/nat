#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-91 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@background
@snb_apps_93
@snb_apps_93_1.2.0
@SSSMP1VUIO-91
@snb_apps_93_005

Feature: SSSMP1VUIO-91 New action: Compliance Request Information (From Compliance Confirmation)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for new workflow action Compliance Request Information
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I wait for end of the processing
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I am getting Alert ID from main content on Alert Details Page
    #Execute Assign action
    When I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
    #Execute Escalate to Compliance action
    When I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Alert status is "Compliance Confirmation"
    #Execute Compliance Request Information action
    When I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Query Team Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    Then I assert that Alert status is "Information Requested"
    #Audit log verification
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    #Information Requested flag verification
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value      |
      | Date From              | 01/05/2009 |
      | Alert ID               | remembered |
      | Information Requested? | Yes        |
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I select value: "Yes" from dropdown list with name: "SNB_INFORMATION_REQUESTED_FLAG"
#    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Assigned To user verification
    When I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I see value: "System User" in field: "pairRight fieldspan_WLM_AlertDetails_AssignedTo"
    #Send Email verification
    When I click element by id: "WLM_AddEmail_EimInttab"
    Then I assert that I can see the element in email preview "From: System UserTo:"

    Examples:
      | users | Action                         | Comment          | AuditFromStatus         | AuditToStatus         | Reason                           | Domain     |
      | admin | Compliance Request Information | Autotest Comment | Compliance Confirmation | Information Requested | Transaction Information Required | Compliance |