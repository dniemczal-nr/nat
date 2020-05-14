#mvn clean verify -Dtags="@AXAGC-815" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-815" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-442
@AXAGC-815

Feature: Checking reason dropdown content for linking alert to new and existing case

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "Test1" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    And I log out

  Scenario: Checking reason dropdown content for linking alert to a new case
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Regrouping of Alerts        |
      | Creation of a specific Case |
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Regrouping of Alerts        |
      | Creation of a specific Case |
    When I click Cancel button on Select Reason and Comment page
    And I log out

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "Test1" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    And I log out

  Scenario: Checking reason dropdown content for linking alert to an existing case
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Regrouping of Alerts        |
      | Creation of a specific Case |
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Regrouping of Alerts        |
      | Creation of a specific Case |
    When I click Cancel button on Select Reason and Comment page
    And I log out