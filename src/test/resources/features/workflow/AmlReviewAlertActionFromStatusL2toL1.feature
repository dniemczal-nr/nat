#mvn clean verify -Dtags="@AXAGC-680" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-680" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@AXAGC-1512

Feature: To check if workflow actions are working correctly for AML Entity Investigator

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_aml_alert_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next AMM Alert"
    When I click on "Investigate (Escalate)" action button on Alert Details page
    And I enter a comment "AT test comment" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that status of the alert is "Escalated" on Alert Details page
    When I log out
    And I log into NetReveal as "test_aml_entity_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | Escalated  |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "Escalated" on Alert Details page

  Scenario: As AML Entity Investigator I want to perform Review the alert action (back to L1) on escalated alerts
    When I click on "Rework Needed" action button on Alert Details page
    Then I assert that workflow action is completed successfully on All Alerts page
    And I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I click on Alert Details button on Alert Details page
    And I click on Alert Management tab on Alert Details page
    And I expand People And Dates section on Alert Details page
    Then I assert that alert is assigned to " " on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Alert Audit Log page:
      | Comment      | Rework needed       |
      | Performed By | AML Investigator_AT |
      | Action       | Rework Needed       |
      | From Status  | Escalated           |
      | To Status    | New                 |
      | Reason       | Not True Match      |
    And I log out