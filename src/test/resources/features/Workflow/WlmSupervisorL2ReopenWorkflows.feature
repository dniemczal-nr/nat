#mvn clean verify -Dtags="@TESTAUTOAI-330" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@HappyNewSprint
@Dungeons&Dragons
@TESTAUTOAI-330
@AXAGC-332

Feature: As a Supervisor L2 user I want to reopen to L1/L2 Alerts which were closed

  Background:
    Given I open NetReveal Environment

  @ignore
  Scenario: As a CoE Alert Analyst I want to close alert so it can be reopened by Supervisor L1 in the next scenario
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "New" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I am logging out

  @ignore
  Scenario: As a COE Supervisor L1 I want to reopen alert (Closed -> New) so it can go to queue of COE Alert Analyst
    When I log into NetReveal as "test_coe_supervisor_l1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Inactive   |
      | Status          | Closed     |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click ReopenL1 button on WLM Alert Details page
    And I click Save button on Action Comment Section in reopen workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "New" on WLM Alert Details page
    And I am logging out

  Scenario: As a CoE Alert Analyst I want to close alert so it can be reopened by Supervisor L2 in the next scenario
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "New" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I am logging out

  Scenario: As a COE Supervisor L2 I want to reopen alert (Closed -> Escalated) so it can go to queue of COE Alert Investigator
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Active     |
      | Status          | Closed L2  |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click ReopenL2 button on WLM Alert Details page
    And I click Save button on Action Comment Section in reopen workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    And I am logging out