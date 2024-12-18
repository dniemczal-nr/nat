#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-97 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

@background
@snb_apps_93
@snb_apps_93_1.3.0
@SSSMP1VUIO-97

Feature: SSSMP1VUIO-97 New action: Compliance Investigation Required from Release Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test for new workflow action Compliance No Response
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Reject action
    And I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
  #Execute Compliance Investigation Required (From Release Requested)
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
  #Audit log verification
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page

    Examples:
      | users | Action                            | Comment          | AuditFromStatus  | AuditToStatus           | Reason                      | Domain         |
      | admin | Compliance Investigation Required | Autotest Comment | Release Requested | Compliance Confirmation | More Investigation Required | Compliance     |