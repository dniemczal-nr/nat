#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-337 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-337
@snb_apps_93_1.8.0
@snb_apps_93_005

Feature: SSSMP1VUIO-337-The alert status is updated to 'Under Investigation' after the Assign action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can set the alert in "Under Investigation" status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Type/Sub-Type   | Payment Operations |
    #And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    #Making ASSIGN Action on Alert in NEW Status
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                            | DROPDOWN FIELD NAME |
      | Investigation Initial Assignment | REASON_CODE         |
    And I select value: "Investigation Initial Assignment" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I assert that Alert status is "<Status1>"
    #Check audit log
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users | Action | Status1             | Reason                           | AuditFromStatus | AuditToStatus       | Domain             |
      | admin | Assign | Under Investigation | Investigation Initial Assignment | New             | Under Investigation | Payment Operations |

  Scenario Outline: Verify if after logging in as admin the user can set the alert in "Under Investigation" status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Active/Inactive | Active              |
      | Status          | Under Investigation |
      | Type/Sub-Type   | Payment Operations  |
    #And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    #Making ASSIGN Action on Alert in UNDER INVESTIGATION Status
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Reassign in absence       | REASON_CODE         |
    And I select value: "Alert ready for treatment" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I select the Alert Details subpage on the Alert Details page
    And I assert that Alert status is "<Status1>"
    #Check audit log
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users | Action | Status1             | Reason                    | AuditFromStatus     | AuditToStatus       | Domain             |
      | admin | Assign | Under Investigation | Alert ready for treatment | Under Investigation | Under Investigation | Payment Operations |