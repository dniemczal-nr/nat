#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-333
@AXAGC-320

Feature: As a CoE Alert Analyst I want to mark false-positive WLM alerts as part of my investigation so they are no longer raised in the system

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Analyst I want to mark false-positive WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out