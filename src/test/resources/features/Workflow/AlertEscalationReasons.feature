#mvn clean verify -Dtags="@TESTAUTOAI-383" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TESTAUTOAI-383
@AXAGC-476

Feature: Escalation reasons

  Background:
    Given I open NetReveal Environment

  @AXAGC-smoke
  Scenario: As CoE Analyst I want to be able to select reasons: Further investigation required, Suspected match
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Further investigation required |
      | Suspected match                |
    When I enter a comment "AT" and submit on Action Comment section
    And I am on Main Menu
    And I am logging out

  Scenario: As CoE Analyst I want to select reason Further investigation required when escalating
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I select Reason "Further investigation required" on Select Reason and Comment page
    And I enter a comment "AT" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  Scenario: As CoE Analyst I want to select reason Suspected match required when escalating
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I select Reason "Suspected match" on Select Reason and Comment page
    And I enter a comment "AT" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out
    