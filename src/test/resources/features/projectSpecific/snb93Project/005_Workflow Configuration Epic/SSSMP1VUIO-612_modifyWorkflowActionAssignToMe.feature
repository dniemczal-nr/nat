#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-612 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev2.ui.1.fs.caws.local -Dapplication.port=9080
@Background

@snb_apps_93
@SSSMP1VUIO-612
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-612-Workflow Action Assign to me

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify WFA Assign to me works as expected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I reset result view on All Alerts Page
    And I am searching for alert with ID "<alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I click on Assign To Me link on the All Alerts Page
    And I assert that Alert status is "Under Investigation"
    #Check audit log
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page


    Examples:
      | users            | alerts | AuditFromStatus | AuditToStatus       | Domain             | Action       | Reason                    | Comment                      |
      | admin            | W%     | New             | Under Investigation | Payment Operations | Assign to me | Alert Ready For Treatment | Assigned to user System User |
