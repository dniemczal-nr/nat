#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-331
@AXAGC-326

Feature: As a CoE Alert Investigator I want to close WLM alerts as part of my investigation without excluding any alert matches

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I provide Escalated alert to link an alert to the case
    When I log into NetReveal as "test_coe_analyst"
    And I am on Home Page
    Then I assert that the screen ID of the page contains: "EIM_InvestigatorHomePage"
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "Test1" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    But I assert that alert has no assignee on Database
    When I am on Main Menu
    And I am logging out

  Scenario: As a CoE Alert Investigator I want to close WLM alerts as part of my investigation without excluding any alert matches
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page
    And I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    And I assert that Excluded statuses are unchanged on WLM Alert Details page
    When I am on Main Menu
    And I am logging out