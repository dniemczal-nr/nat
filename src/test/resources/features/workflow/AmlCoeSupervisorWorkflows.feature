#mvn clean verify -Dtags="@AXAGC-678" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-499
@AXAGC-678

Feature: To check if AML alerts for Coe Alert Supervisor has correct AML workflow

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu

  Scenario: To check if AML alerts for Coe Alert Supervisor has correct AML workflow
    When  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I click on "Assign alert" action button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM_Alert_Assign"
    When I search for "%Alert Analyst%" on Alert Assign page
    And I click on matching user credentials from first row on Alert Assign page
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Triage" on Alert Details page
    When I click on Audit button on Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value                    |
      | Comment      | automated test           |
      | Performed By | Coe AMM Alert Supervisor |
      | Action       | Assign alert             |
      | From Status  | New                      |
      | To Status    | Triage                   |
    When I click on Alert Details button on Alert Audit Log page
    Then I log out