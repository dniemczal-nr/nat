#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-89 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

#Turning off the Beast Test Case until workflow action config will be amended

#@snb_apps_93
#@SSSMP1VUIO-89
#@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-89-Action Investigation Required change status from 'Escalation Requested' to 'Under Investigation'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Escalation Requested" status and then select Investigation Required from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
      #MAKING ASSIGN ACTION ON ALERT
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
    #MAKING REQUEST ESCALATION ACTION ON ALERT
    When I hove over Key Actions button
    #And I select key action type: "<Action1>"
    And I click element by id: "SNB_WLM__uRequestEscalation(UnderInvest)"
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
    #MAKING INVESTIGATION REQUIRED ACTION ON ALERT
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
      | users | Action | Reason                    | Comment          | AuditFromStatus | AuditToStatus       | Domain | Action1            | Reason1                          | AuditFromStatus1    | AuditToStatus1       | Domain1            | Action2                | Reason2                          | AuditFromStatus2     | AuditToStatus2      | Domain2            |
      | admin | Assign | Alert ready for treatment | Autotest Comment | New             | Under Investigation |        | Request Escalation | Require Compliance Investigation | Under Investigation | Escalation Requested | Payment Operations | Investigation Required | Transaction Information Required | Escalation Requested | Under Investigation | Payment Operations |



