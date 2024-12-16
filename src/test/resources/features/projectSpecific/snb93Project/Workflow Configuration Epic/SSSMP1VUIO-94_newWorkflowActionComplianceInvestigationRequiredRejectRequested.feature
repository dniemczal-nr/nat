#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-94 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

@background
@snb_apps_93
@snb_apps_93_1.3.0
@SSSMP1VUIO-94

Feature: SSSMP1VUIO-94 New action: Compliance Investigation Required

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for new workflow action Compliance Investigation Required
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign to Under Investigation action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Escalation
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #Execute Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
  #Execute Invalid Escalation
    And I hove over Key Actions button
    And I select key action type: "Invalid Escalation"
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME                |
      | Invalid Escalation                       | REASON_CODE                        |
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Payment Operations Investigator Group    | GROUP_ID                         |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
  #Execute Compliance Investigation Required (From Reject Requested)
    And I select key action type: "Compliance Investigation Required"
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | More Investigation Required            | REASON_CODE         |
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
  #Audit log verification
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page

    Examples:
      | users | Action                            | Comment          | AuditFromStatus  | AuditToStatus           | Reason                      | Domain                 |
      | admin | Compliance Investigation Required | Autotest Comment | Reject Requested | Compliance Confirmation | More Investigation Required | Payment Operations     |