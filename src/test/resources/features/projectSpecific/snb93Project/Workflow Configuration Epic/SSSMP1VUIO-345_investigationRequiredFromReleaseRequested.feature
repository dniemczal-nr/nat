#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@001_send_test_messages
@snb_apps_93
@SSSMP1VUIO-345
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-345-Action Investigation Required change status from 'Release Requested' to 'Under Investigation'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Release Requested" status and then select Investigation Required from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Active/Inactive | Active             |
      | Status          | New                |
      | Type/Sub-Type   | Payment Operations |
    And I wait for end of the processing
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #Execute Request Release action
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    #Execute Investigation Required action
    And I hove over Key Actions button
    When I select key action type: "Investigation Required"
        #Verify reason on wizard screen
    And I see following values in dropdown field
      | VALUE                                    | DROPDOWN FIELD NAME                |
      | Transaction Information Required         | REASON_CODE                        |
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
        #Verify alert status after action
    And I assert that Alert status is "Under Investigation"
    #Audit log verification
    When I go to audit log on WLM alert
    Then I assert that following action: "<Action>" is present on Alert Audit Log page
    Then I assert that following comment: "<Comment>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason>" is present on Alert Audit Log page
    Then I assert that following domain: "<Domain>" is present on Alert Audit Log page
    #User verification
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I see value: "System User" in field: "pairRight fieldspan_WLM_AlertDetails_AssignedTo"

    Examples:
      | users | Action                 | Comment          | AuditFromStatus   | AuditToStatus       | Reason                           | Domain             |
      | admin | Investigation Required | Autotest Comment | Release Requested | Under Investigation | Transaction Information Required | Payment Operations |