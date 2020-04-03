#mvn clean verify -Dtags="@AXAGC-321" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-321
@AXAGC-321

Feature: As a CoE Alert Analyst I want to close WLM alerts as part of my investigation without excluding any alert matches

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst I want to close WLM alerts without excluding any alerts matches
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page
    And I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I assert that Excluded statuses are unchanged on WLM Alert Details page
    When I am on Main Menu
    And I am logging out