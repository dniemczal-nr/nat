#mvn clean verify -Dtags="@TESTAUTOAI-321" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests roles and work flows in managing WLM alert queues

  Background:
    Given I open NetReveal Environment

  @EnterTheDragon
  @TESTAUTOAI-323
  @AXAGC-322
  @R-446
  Scenario: Check if drop downs items are added correctly on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__SLAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    Then I assert that status is changed to Escalated on WLM Alert Details page
    And I assert that alert has no assignee on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-333
  @AXAGC-320
  @R-444
  Scenario: As a CoE Alert Analyst I want to mark false-positive WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Disproved" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-321
  @AXAGC-321
  @R-445
  Scenario: As a CoE Alert Analyst I want to close WLM alerts without excluding any alerts matches
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    #And I assert that alert is assigned to user "test_coe_analyst" in database
    When I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    #And I assert that status of alert is "Closed" on WLM Alert Details page
    And I assert that Excluded statuses are unchanged on WLM Alert Details page
    When I am on Main Menu
    And I am logging out