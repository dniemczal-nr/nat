#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-90 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@snb_apps_93
@SSSMP1VUIO-90
@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-90-Workflow Action Escalate to Compliance

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify WFA Escalate to Compliance work as expected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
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
    Then I wait for end of the processing
    #Request Escalation
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Payment Operations Supervisor Group      | GROUP_ID                         |
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Alert status is "Escalation Requested"
    #Test Compliance escalation wizard screen
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME              |
      | Compliance Investigator Group            | GROUP_ID                         |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Alert status is "Compliance Confirmation"
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page

    Examples:
      | users | alerts  | AuditFromStatus       | AuditToStatus            |  Domain               |  Action                 |  Reason                       |  Comment            |
      | admin | W%      | Escalation Requested  | Compliance Confirmation  |  Payment Operations   |  Escalate to Compliance |  More Investigation Required  |  Autotest Comment   |
