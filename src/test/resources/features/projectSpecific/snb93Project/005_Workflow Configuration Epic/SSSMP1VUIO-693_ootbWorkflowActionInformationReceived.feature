#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-693 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-693
@snb_apps_93_1.8.0
@snb_apps_93_005

Feature: SSSMP1VUIO-693-Workflow Action Information Received (from Information Requested)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify WFA Information Received (from Information Requested) works as expected
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | <alerts> |
      | Active/Inactive | Active   |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Execute Request Information action
    And I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
    #Execute Information Received action
    And I hove over Key Actions button
    And I select key action type: "Information Received"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Alert Details Page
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
      | users | alerts | AuditFromStatus       | AuditToStatus       | Domain             | Action               | Reason                      | Comment          |
      | admin | W%     | Information Requested | Under Investigation | Payment Operations | Information Received | More Investigation Required | Autotest Comment |
