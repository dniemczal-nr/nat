#mvn clean verify -Dtags="@TESTAUTOAI-300" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Workflow test cases

  Background:
    Given I open NetReveal Environment

  @EnterTheDragon
  @TESTAUTOAI-323
  @AXAGC-322
  @R-446
  Scenario: As a CoE Alert Analyst I want to escalate WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__SLAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    Then I assert that status of alert is changed to "Escalated" on WLM Alert Details page
    And I assert that alert has no assignee
#    And I assert that alert is now in L2 queue - to_do


  @EnterTheDragon
  @TESTAUTOAI-3xx
  @AXAGC-319
  @R-446
  Scenario: As a CoE Alert Analyst I want to have access to alerts which should be investigated in the first place
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"

  @EnterTheDragon
  @TESTAUTOAI-3xx
  @AXAGC-319
  @R-446
  Scenario: As a CoE Alert Analyst I want to have access to alerts which should be investigated in the first place
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that alert is assigned to user test_coe_investigator in database