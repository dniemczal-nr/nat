#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-76 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-76
@snb_apps_93_1.3.0
#@snb_apps_93_005 - disabled as transition is covered by NewToReleased.feature (SNB 6) and email wizard by EmailWizard.feature

Feature: SSSMP1VUIO-76-Workflow Action Request Release From No-Response

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can perform No Response from Information Requested Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/11/2024 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | <Status>   |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "<Action>"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Execute No Response action
    And I click button with label: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | <Group> | GROUP_ID            |
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_AlertDetails_AssignedTo"
    And I navigate to "Audit Log" tab on TF Alert Details Page
    #Execute Request Release action
    And I click button with label: "Request Release"
    And I see only following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | <Group2> | GROUP_ID            |
    And I search and select for "%System%" user in "<Group2>" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_AlertDetails_AssignedTo"
    And I navigate to "Audit Log" tab on TF Alert Details Page
    #Check audit log
    Then I assert that following action: "<ActionAudit>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<TypeSubType>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users | Status | TypeSubType        | Action | Group                                 | Group2                              | ActionAudit     | Reason | Comment          | AuditFromStatus | AuditToStatus     |
      | admin | New    | Payment Operations | Assign | Payment Operations Investigator Group | Payment Operations Supervisor Group | Request Release | Others | Autotest Comment | No Response     | Release Requested |