#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-92 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

@background
@snb_apps_93
@snb_apps_93_1.3.0
@SSSMP1VUIO-92
@snb_apps_93_005

Feature: SSSMP1VUIO-92 New action: Compliance No Response

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for new workflow action Compliance No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
  #Execute Assign action
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
  #Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
  #Execute Escalate to Compliance action
    When I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Alert status is "Compliance Confirmation"
  #Execute Compliance Request Information action
    When I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    Then I assert that Alert status is "Information Requested"
  #Execute Compliance No Response action
    When I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Alert status is "Compliance Confirmation"
  #Audit log verification
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page

    Examples:
      | users | Action                 | Comment          | AuditFromStatus       | AuditToStatus           | Reason               | Domain     |
      | admin | Compliance No Response | Autotest Comment | Information Requested | Compliance Confirmation | Information Received | Compliance |