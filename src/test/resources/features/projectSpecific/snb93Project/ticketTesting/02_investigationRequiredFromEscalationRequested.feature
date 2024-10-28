#clean verify -Dcucumber.filter.tags=@SNBFeature2 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080
@Background
@TestOnDemand102
@SNBFeature2
@screenshot

Feature: 02_investigationRequiredFromEscalationRequested
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Escalation Requested" status and then select Investigation Required from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<typeSubType>" value
    And I filter results by "Status" column with "<Status>" value
    And I open alert in status "<Status>" on All Alerts Page
    And I select key action "<Action>" on Alert Details Page
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I click element by id: "WLM__ReasonAndCommentEdit__REASON_CODE"
    And I assert that I can see any element with text "Alert ready for treatment"
    And I assert that I can see any element with text "Reassign in absence"
    And I assert that I can see any element with text "Other"
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I go to audit log on WLM alert
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page
    When I hove over Key Actions button
    And I select key action type: "<Action1>"
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I go to audit log on WLM alert
    Then I assert that following action: "<Action1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
    And I select key action type: "<Action2>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that following action: "<Action2>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason2>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus2>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus2>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain2>" is present on Alert Audit Log page

    Examples:
      | users |alerts| typeSubType             | Status | Action  | Reason                    | Comment          | AuditFromStatus     | AuditToStatus       | Domain | Action1             | Reason1                          | AuditFromStatus1    | AuditToStatus1       | Domain1               |Action2                | Reason2                          | AuditFromStatus2    | AuditToStatus2       | Domain2               |
      | admin |W%    | Transaction filtering   | New    | Assign  | Alert ready for treatment | Autotest Comment | New                 | Under Investigation |        | Request Escalation  | Require Compliance Investigation | Under Investigation | Escalation Requested | Transaction Filtering |Investigation Required | Transaction Information Required | Escalation Requested| Under Investigation  | Transaction Filtering |



