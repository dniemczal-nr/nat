#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-96 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev2.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@snb_apps_93
@SSSMP1VUIO-96
@snb_apps_93_1.2.0

Feature: SSSMP1VUIO-96-Workflow Action Compliance Request Release

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify WFA Escalate to Compliance work as expected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Escalation
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Test Compliance escalation wizard screen
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Test Compliance Request Release wizard screen
    And I hove over Key Actions button
    And I select key action type: "Compliance Request Release"
    And I see following values in dropdown field
      | VALUE                                                   | DROPDOWN FIELD NAME |
      | No concern after reviewing the provided information     | REASON_CODE         |
      | No match between the watchperson and the party involved | REASON_CODE         |
      | No sanctions concern                                    | REASON_CODE         |
      | Others                                                  | REASON_CODE         |
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Compliance Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_AlertDetails_AssignedTo"
    #Check audit log
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page

    Examples:
      | users | alerts | AuditFromStatus         | AuditToStatus     | Domain     | Action                     | Reason                                              | Comment          |
      | admin | W%     | Compliance Confirmation | Release Requested | Compliance | Compliance Request Release | No concern after reviewing the provided information | Autotest Comment |
